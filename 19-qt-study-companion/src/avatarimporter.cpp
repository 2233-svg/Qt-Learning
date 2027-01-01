#include "avatarimporter.h"
#include "projectdata.h"

#include <QCoreApplication>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QStandardPaths>

AvatarImporter::AvatarImporter(QObject *parent) : QObject(parent)
{
    m_timeout.setSingleShot(true);
    m_timeout.setInterval(120'000);
    connect(&m_timeout, &QTimer::timeout, this, [this] { m_process.kill(); });
    connect(&m_process, &QProcess::errorOccurred, this, [this](QProcess::ProcessError error) {
        if (error == QProcess::FailedToStart)
            fail(tr("无法启动 PMX 转换工具，请检查安装目录中的 pmx-tools。"));
    });
    connect(&m_process, &QProcess::finished, this, [this](int code, QProcess::ExitStatus status) {
        if (!m_output)
            return;
        const QString rigPath = m_output->filePath(QStringLiteral("OfficialRig.qml"));
        if (status == QProcess::NormalExit && code == 0 && QFileInfo(rigPath).isFile()) {
            m_timeout.stop();
            emit prepared(QUrl::fromLocalFile(rigPath));
            return;
        }
        if (!m_timeout.isActive())
            fail(tr("PMX 转换超时，请检查模型和贴图后重试。"));
        else if (code == 3)
            fail(tr("这个 PMX 缺少兼容的角色网格或骨骼。请选择角色模型。"));
        else if (code == 4)
            fail(tr("模型包缺少文件。请保留 PMX 旁的原始 tex 贴图目录。"));
        else if (code == 5)
            fail(tr("当前 Python 缺少 Pillow，请安装 Pillow 或使用已附带 PMX 工具的安装版。"));
        else if (code == 6)
            fail(tr("PMX 安全校验未通过。请检查模型结构、贴图路径和图像尺寸。"));
        else
            fail(tr("无法转换这个 PMX。请确认模型文件完整，且原始贴图位于模型旁。"));
    });
}

AvatarImporter::~AvatarImporter()
{
    m_process.disconnect(this);
    if (m_process.state() != QProcess::NotRunning) {
        m_process.kill();
        m_process.waitForFinished();
    }
}

QString AvatarImporter::storagePath()
{
    const QString data = ProjectData::persistentDataDirectory();
    return data.isEmpty() ? QString() : QDir(data).filePath(QStringLiteral("avatars"));
}

bool AvatarImporter::busy() const { return m_output != nullptr; }

QString AvatarImporter::start(const QUrl &file)
{
    if (busy())
        return tr("正在导入一个模型，请稍候。");
    const QFileInfo pmx(file.toLocalFile());
    if (!file.isLocalFile() || !pmx.isFile() || !pmx.isReadable()
        || pmx.suffix().compare(QStringLiteral("pmx"), Qt::CaseInsensitive) != 0)
        return tr("请选择可读取的本地 .pmx 模型文件。");
    if (pmx.size() < 9 || pmx.size() > 64 * 1024 * 1024)
        return tr("PMX 文件为空或超过 64 MB。");
    QFile input(pmx.absoluteFilePath());
    if (!input.open(QIODevice::ReadOnly) || input.read(4) != QByteArrayLiteral("PMX "))
        return tr("该文件没有有效的 PMX 文件头。");
    input.close();

    const QDir tools(QCoreApplication::applicationDirPath() + QStringLiteral("/pmx-tools"));
#ifdef Q_OS_WIN
    const QString suffix = QStringLiteral(".exe");
#else
    const QString suffix;
#endif
    const QString balsamName = QStringLiteral("balsam") + suffix;
    QString balsam = tools.filePath(QStringLiteral("qt/") + balsamName);
    if (!QFileInfo(balsam).isExecutable())
        balsam = QStandardPaths::findExecutable(balsamName);
    if (balsam.isEmpty())
        return tr("找不到 Qt Quick 3D 的 Balsam 转换工具，请使用完整安装目录。");

    QString program = tools.filePath(QStringLiteral("prepare-avatar") + suffix);
    QStringList arguments;
    if (!QFileInfo(program).isExecutable()) {
        program = tools.filePath(QStringLiteral("python/python") + suffix);
        if (!QFileInfo(program).isExecutable())
            program = QStandardPaths::findExecutable(QStringLiteral("python3"));
        if (program.isEmpty())
            program = QStandardPaths::findExecutable(QStringLiteral("python"));
        const auto script = tools.filePath(QStringLiteral("prepare_avatar.py"));
        if (program.isEmpty() || !QFileInfo(script).isFile())
            return tr("缺少 PMX 转换工具，请使用完整安装目录，或安装 Python 和 Pillow。");
        arguments.append(script);
    }

    const QString storage = storagePath();
    if (storage.isEmpty() || !QDir().mkpath(storage))
        return tr("无法创建本机模型目录。");
    auto output = std::make_unique<QTemporaryDir>(storage + QStringLiteral("/pmx-XXXXXX"));
    if (!output->isValid())
        return tr("无法在本机模型目录中写入文件。");
    arguments << QStringLiteral("--pmx") << pmx.absoluteFilePath()
              << QStringLiteral("--balsam") << balsam
              << QStringLiteral("--output") << output->path();

    auto environment = QProcessEnvironment::systemEnvironment();
    environment.remove(QStringLiteral("STUDY_COMPANION_API_KEY"));
    environment.remove(QStringLiteral("OPENAI_API_KEY"));
    m_process.setProcessEnvironment(environment);
    m_process.setStandardOutputFile(QProcess::nullDevice());
    m_process.setStandardErrorFile(QProcess::nullDevice());
    m_output = std::move(output);
    m_timeout.start();
    m_process.start(program, arguments);
    emit busyChanged();
    return {};
}

void AvatarImporter::finishLoad(bool ready)
{
    if (!m_output)
        return;
    if (ready) {
        m_output->setAutoRemove(false);
        m_output.reset();
        emit busyChanged();
    } else {
        fail(tr("Qt Quick 3D 无法加载转换后的角色。"));
    }
}

void AvatarImporter::fail(const QString &message)
{
    m_timeout.stop();
    m_output.reset();
    emit busyChanged();
    emit failed(message);
}
