#include "practiceide.h"
#include "projectdata.h"

#include <QDesktopServices>
#include <QFile>
#include <QJsonDocument>
#include <QJsonObject>
#include <QRegularExpression>
#include <QSaveFile>
#include <QUuid>
#include <QUrlQuery>

#ifdef STUDY_COMPANION_CPP_IDE
#include <qt_windows.h>
#endif

namespace
{
bool copyTemplate(const QDir &workspace, const QString &relative)
{
    const auto path = workspace.filePath(relative);
    const QFileInfo info(path);
    if (info.isSymLink() || info.isJunction())
        return false;
    return info.exists() ? info.isFile()
        : ProjectData::copyFileAtomically(QStringLiteral(":/cpp-practice/") + relative, path);
}
}

PracticeIde::PracticeIde(QObject *parent) : QObject(parent)
{
    m_server.setProcessChannelMode(QProcess::MergedChannels);
    m_startTimeout.setSingleShot(true);
    m_startTimeout.setInterval(45000);
    connect(&m_startTimeout, &QTimer::timeout, this, [this] {
        setFailure(tr("编辑器启动超时，请重试。"));
        shutdownServer();
    });
    connect(&m_server, &QProcess::started, this, &PracticeIde::attachProcessJob);
    connect(&m_server, &QProcess::readyRead, this, &PracticeIde::readServerOutput);
    connect(&m_server, &QProcess::errorOccurred, this, [this](QProcess::ProcessError error) {
        if (error == QProcess::FailedToStart)
            setFailure(tr("无法启动随包提供的编辑器。请检查安装目录是否完整。"));
    });
    connect(&m_server, &QProcess::finished, this, [this] {
        if (m_starting || !m_url.isEmpty()) {
            setFailure(tr("本地编辑器已退出。可以重新打开练习台。"));
            shutdownServer();
        }
    });
}

PracticeIde::~PracticeIde()
{
    m_server.disconnect(this);
    shutdownServer();
}

bool PracticeIde::supported() const
{
#ifdef STUDY_COMPANION_CPP_IDE
    return true;
#else
    return false;
#endif
}

bool PracticeIde::prepareWorkspace()
{
    const auto data = ProjectData::persistentDataDirectory();
    if (data.isEmpty())
        return false;
    const QDir workspace(QDir(data).filePath(QStringLiteral("cpp-practice")));
    const auto directory = QFileInfo(workspace.absolutePath());
    const auto settings = QFileInfo(workspace.filePath(QStringLiteral(".vscode")));
    const auto initialized = QFileInfo(workspace.filePath(QStringLiteral(".studycompanion-cpp-practice-v1")));
    if (directory.isSymLink() || directory.isJunction() || settings.isSymLink() || settings.isJunction()
        || initialized.isSymLink() || initialized.isJunction())
        return false;
    if (initialized.isFile()) {
        m_workspace = workspace.absolutePath();
        return true;
    }
    if (!QDir().mkpath(workspace.filePath(QStringLiteral(".vscode"))))
        return false;
    for (const auto &file : {QStringLiteral("main.cpp"), QStringLiteral("CMakeLists.txt"),
                            QStringLiteral("CMakePresets.json"), QStringLiteral(".vscode/tasks.json"),
                            QStringLiteral(".vscode/launch.json"), QStringLiteral(".vscode/settings.json")}) {
        if (!copyTemplate(workspace, file))
            return false;
    }
    QSaveFile marker(initialized.absoluteFilePath());
    if (!marker.open(QIODevice::WriteOnly) || marker.write("1\n") != 2 || !marker.commit())
        return false;
    m_workspace = workspace.absolutePath();
    return true;
}

void PracticeIde::start(bool confirmed)
{
    if (!confirmed)
        return;
#ifdef STUDY_COMPANION_CPP_IDE
    if (m_server.state() != QProcess::NotRunning || !m_url.isEmpty())
        return;
    const QDir runtime(QDir(QCoreApplication::applicationDirPath()).filePath(QStringLiteral("cpp-ide-runtime")));
    const auto editor = runtime.filePath(QStringLiteral("editor"));
    const auto node = runtime.filePath(QStringLiteral("editor/lib/node.exe"));
    const QDir bin(runtime.filePath(QStringLiteral("toolchain/bin")));
    if (!QFileInfo(node).isFile() || !QFileInfo(QDir(editor).filePath(QStringLiteral("out/node/entry.js"))).isFile()) {
        setFailure(tr("安装目录里缺少完整的 code-server 运行包。"));
        return;
    }
    for (const auto &tool : {QStringLiteral("g++.exe"), QStringLiteral("cmake.exe"), QStringLiteral("ninja.exe"),
                            QStringLiteral("clangd.exe"), QStringLiteral("gdb.exe")}) {
        if (!QFileInfo(bin.filePath(tool)).isFile()) {
            setFailure(tr("安装目录里缺少 C++ 工具 %1。").arg(tool));
            return;
        }
    }
    if (!prepareWorkspace()) {
        setFailure(tr("无法创建本地练习文件夹或初始项目。请检查数据目录。"));
        return;
    }

    const auto local = QStandardPaths::writableLocation(QStandardPaths::AppLocalDataLocation);
    if (local.isEmpty()) {
        setFailure(tr("找不到 Windows 用户缓存目录。"));
        return;
    }
    // CMake caches contain the absolute source and compiler paths.
    const auto identity = QUuid::createUuidV5(QUuid(QStringLiteral("{c7c768c1-8ad4-42ed-894b-c66e4cceff76}")),
        (m_workspace + u'\n' + bin.path()).toCaseFolded()).toString(QUuid::WithoutBraces);
    const QDir localIde(QDir(local).filePath(QStringLiteral("cpp-ide/") + identity));
    const auto build = localIde.filePath(QStringLiteral("build"));
    const QDir persistentIde(QFileInfo(m_workspace).dir().filePath(QStringLiteral("cpp-ide")));
    const auto profile = persistentIde.filePath(QStringLiteral("profile"));
    const auto extensions = persistentIde.filePath(QStringLiteral("extensions"));
    const auto profileSettings = QDir(profile).filePath(QStringLiteral("User/settings.json"));
    if (!QDir().mkpath(QFileInfo(profileSettings).absolutePath()) || !QDir().mkpath(extensions)) {
        setFailure(tr("无法创建持久化 IDE 设置和扩展目录。"));
        return;
    }
    if (!QFileInfo::exists(profileSettings)) {
        const auto settings = QJsonDocument(QJsonObject{
            {QStringLiteral("chat.disableAIFeatures"), true},
            {QStringLiteral("workbench.startupEditor"), QStringLiteral("none")}}).toJson();
        QSaveFile preferences(profileSettings);
        if (!preferences.open(QIODevice::WriteOnly) || preferences.write(settings) != settings.size() || !preferences.commit()) {
            setFailure(tr("无法保存本地 IDE 的编译器设置。"));
            return;
        }
    }
    if (!QDir().mkpath(localIde.absolutePath())) {
        setFailure(tr("无法创建本机 IDE 缓存目录。"));
        return;
    }
    m_serverFiles = std::make_unique<QTemporaryDir>(localIde.filePath(QStringLiteral("session-XXXXXX")));
    if (!m_serverFiles->isValid()) {
        setFailure(tr("无法创建编辑器本次会话的配置目录。"));
        return;
    }
    const auto config = m_serverFiles->filePath(QStringLiteral("config.yaml"));
    QSaveFile file(config);
    if (!file.open(QIODevice::WriteOnly) || file.write("{}\n") != 3 || !file.commit()) {
        setFailure(tr("无法写入本次会话的配置。"));
        return;
    }

    m_password = QUuid::createUuid().toString(QUuid::Id128) + QUuid::createUuid().toString(QUuid::Id128);
    m_loginAttempted = false;
    auto env = QProcessEnvironment::systemEnvironment();
    for (const auto &key : env.keys()) {
        if (key.startsWith(QStringLiteral("CODE_SERVER_"), Qt::CaseInsensitive)
            || key.startsWith(QStringLiteral("CS_"), Qt::CaseInsensitive)
            || key.startsWith(QStringLiteral("VSCODE_"), Qt::CaseInsensitive)
            || key.endsWith(QStringLiteral("_API_KEY"), Qt::CaseInsensitive))
            env.remove(key);
    }
    for (const auto &key : {QStringLiteral("PORT"), QStringLiteral("HASHED_PASSWORD"), QStringLiteral("NODE_OPTIONS"),
                            QStringLiteral("NODE_PATH"), QStringLiteral("GITHUB_TOKEN"), QStringLiteral("GH_TOKEN"),
                            QStringLiteral("CMAKE_GENERATOR"), QStringLiteral("CMAKE_TOOLCHAIN_FILE")})
        env.remove(key);
    env.insert(QStringLiteral("PASSWORD"), m_password);
    env.insert(QStringLiteral("PATH"), QDir::toNativeSeparators(bin.path()) + u';' + env.value(QStringLiteral("PATH")));
    env.insert(QStringLiteral("STUDY_CPP_BUILD_DIR"), build);
    env.insert(QStringLiteral("CLANGD_FLAGS"), QStringLiteral("\"--compile-commands-dir=%1\" \"--query-driver=%2\"")
        .arg(build, bin.filePath(QStringLiteral("g++.exe"))));
    m_server.setProcessEnvironment(env);
    m_server.setWorkingDirectory(m_workspace);
    m_server.setProgram(node);
    m_server.setArguments({editor, QStringLiteral("--config"), config,
        QStringLiteral("--auth"), QStringLiteral("password"),
        QStringLiteral("--bind-addr"), QStringLiteral("127.0.0.1:0"),
        QStringLiteral("--cookie-suffix"), identity,
        QStringLiteral("--disable-telemetry"), QStringLiteral("--disable-update-check"), QStringLiteral("--disable-proxy"),
        QStringLiteral("--ignore-last-opened"), QStringLiteral("--user-data-dir"), profile,
        QStringLiteral("--extensions-dir"), extensions, m_workspace});

    m_output.clear();
    m_status = tr("正在启动本地编辑器…");
    m_starting = true;
    m_startTimeout.start();
    emit changed();
    m_server.start();
#else
    setFailure(tr("此构建没有 Windows x64 C++ 练习台。"));
#endif
}

void PracticeIde::attachProcessJob()
{
#ifdef STUDY_COMPANION_CPP_IDE
    const auto job = CreateJobObjectW(nullptr, nullptr);
    JOBOBJECT_EXTENDED_LIMIT_INFORMATION limits{};
    limits.BasicLimitInformation.LimitFlags = JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE
        | JOB_OBJECT_LIMIT_ACTIVE_PROCESS | JOB_OBJECT_LIMIT_PROCESS_MEMORY
        | JOB_OBJECT_LIMIT_JOB_MEMORY | JOB_OBJECT_LIMIT_DIE_ON_UNHANDLED_EXCEPTION;
    // Bound runaway process trees while leaving normal compiler and editor
    // workloads room to run. These are resource limits for a process running
    // with the current Windows user's existing permissions, not a sandbox.
    limits.BasicLimitInformation.ActiveProcessLimit = 64;
    limits.ProcessMemoryLimit = SIZE_T(2) * 1024 * 1024 * 1024;
    limits.JobMemoryLimit = SIZE_T(6) * 1024 * 1024 * 1024;
    const auto process = OpenProcess(PROCESS_SET_QUOTA | PROCESS_TERMINATE, FALSE, DWORD(m_server.processId()));
    const bool assigned = job && process
        && SetInformationJobObject(job, JobObjectExtendedLimitInformation, &limits, sizeof(limits))
        && AssignProcessToJobObject(job, process);
    if (process)
        CloseHandle(process);
    if (!assigned) {
        if (job)
            CloseHandle(job);
        setFailure(tr("无法管理编辑器子进程，请重新打开桌宠后重试。"));
        shutdownServer();
        return;
    }
    m_processJob = job;
#endif
}

void PracticeIde::readServerOutput()
{
    const auto output = m_server.readAll();
    if (!m_starting || !m_processJob)
        return;
    m_output += output;
    static const QRegularExpression address(QStringLiteral(R"(HTTP server listening on http://127[.]0[.]0[.]1:([0-9]+)/)"));
    const auto match = address.match(QString::fromUtf8(m_output));
    if (!match.hasMatch()) {
        m_output = m_output.right(16 * 1024);
        return;
    }
    const auto port = match.captured(1).toInt();
    if (port <= 0 || port > 65535)
        return;
    m_url = QUrl(QStringLiteral("http://127.0.0.1:%1/").arg(port));
    // Code OSS's browser workspace provider expects an absolute URI path, even on Windows.
    QUrlQuery query;
    query.addQueryItem(QStringLiteral("folder"), QUrl::fromLocalFile(m_workspace).path(QUrl::FullyEncoded));
    m_url.setQuery(query);
    m_output.clear();
    m_startTimeout.stop();
    m_starting = false;
    m_status.clear();
    emit changed();
}

bool PracticeIde::allowsNavigation(const QUrl &url) const
{
    return !m_url.isEmpty() && url.scheme() == m_url.scheme() && url.host() == m_url.host()
        && url.port() == m_url.port() && url.userInfo().isEmpty();
}

QString PracticeIde::loginScript(const QUrl &url)
{
    if (m_loginAttempted || !allowsNavigation(url) || url.path() != QStringLiteral("/login") || m_password.isEmpty())
        return {};
    m_loginAttempted = true;
    return QStringLiteral("(function(){const p=document.querySelector('form.login-form input[name=password]');"
                          "if(p&&p.form){p.value='%1';p.form.requestSubmit();}})();").arg(m_password);
}

bool PracticeIde::openWorkspaceFolder()
{
    return !m_workspace.isEmpty() && QDesktopServices::openUrl(QUrl::fromLocalFile(m_workspace));
}

void PracticeIde::reportWebError()
{
    if (m_url.isEmpty())
        return;
    m_status = tr("没能载入本地工作台。关闭编辑器后可以重试。");
    emit changed();
}

void PracticeIde::setFailure(const QString &reason)
{
    m_startTimeout.stop();
    m_starting = false;
    m_url.clear();
    m_password.clear();
    m_status = reason;
    emit changed();
}

void PracticeIde::stop()
{
    m_startTimeout.stop();
    m_starting = false;
    m_url.clear();
    m_password.clear();
    m_status.clear();
    shutdownServer();
    emit changed();
}

void PracticeIde::shutdownServer()
{
#ifdef STUDY_COMPANION_CPP_IDE
    if (m_processJob) {
        CloseHandle(m_processJob);
        m_processJob = nullptr;
    }
#endif
    if (m_server.state() != QProcess::NotRunning) {
        m_server.kill();
        m_server.waitForFinished(1500);
    }
    m_serverFiles.reset();
}
