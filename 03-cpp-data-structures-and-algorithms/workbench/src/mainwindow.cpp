#include "mainwindow.hpp"
#include "code_editor.hpp"
#include "visual_canvas.hpp"

#include <QComboBox>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QJsonDocument>
#include <QLabel>
#include <QListWidget>
#include <QPlainTextEdit>
#include <QProcessEnvironment>
#include <QPushButton>
#include <QRegularExpression>
#include <QSaveFile>
#include <QSignalBlocker>
#include <QSlider>
#include <QSpinBox>
#include <QSplitter>
#include <QStandardPaths>
#include <QTabWidget>
#include <QVBoxLayout>
#include <QVersionNumber>

#include <algorithm>
#include <optional>

#ifndef DSA_SOURCE_ROOT
#define DSA_SOURCE_ROOT "."
#endif
#ifndef DSA_CMAKE_COMMAND
#define DSA_CMAKE_COMMAND "cmake"
#endif
#ifndef DSA_CXX_COMPILER
#define DSA_CXX_COMPILER ""
#endif
#ifndef DSA_GENERATOR
#define DSA_GENERATOR "Ninja"
#endif
#ifndef DSA_GENERATOR_PLATFORM
#define DSA_GENERATOR_PLATFORM ""
#endif
#ifndef DSA_GENERATOR_TOOLSET
#define DSA_GENERATOR_TOOLSET ""
#endif
#ifndef DSA_MAKE_PROGRAM
#define DSA_MAKE_PROGRAM ""
#endif

namespace {
struct MsvcToolchainEnvironment {
    QProcessEnvironment environment;
    QString resourceCompiler;
    QString manifestTool;
};

void prependEnvironmentPaths(QProcessEnvironment& environment,
                             const QString& variable,
                             const QStringList& paths)
{
    QStringList values;
    for (const QString& path : paths) {
        if (!path.isEmpty() && !values.contains(path, Qt::CaseInsensitive))
            values.append(path);
    }
    const QString existing = environment.value(variable);
    if (!existing.isEmpty())
        values.append(existing);
    if (!values.isEmpty())
        environment.insert(variable, values.join(QLatin1Char(';')));
}

QString windowsKitRoot()
{
    const QString configured = qEnvironmentVariable("WindowsSdkDir");
    if (!configured.isEmpty() && QDir(configured).exists())
        return QDir(configured).absolutePath();

    const QString programFilesX86 = qEnvironmentVariable("ProgramFiles(x86)");
    if (!programFilesX86.isEmpty()) {
        const QString candidate = QDir(programFilesX86).filePath(QStringLiteral("Windows Kits/10"));
        if (QDir(candidate).exists())
            return QDir(candidate).absolutePath();
    }

    const QString programFiles = qEnvironmentVariable("ProgramFiles");
    if (!programFiles.isEmpty()) {
        const QString candidate = QDir(programFiles).filePath(QStringLiteral("Windows Kits/10"));
        if (QDir(candidate).exists())
            return QDir(candidate).absolutePath();
    }
    return {};
}

QString newestWindowsKitVersion(const QString& sdkRoot)
{
    const QString configured = qEnvironmentVariable("WindowsSDKVersion")
                                   .trimmed()
                                   .remove(QLatin1Char('/'))
                                   .remove(QLatin1Char('\\'));
    const QDir includeRoot(QDir(sdkRoot).filePath(QStringLiteral("Include")));
    if (!configured.isEmpty() && QDir(includeRoot.filePath(configured)).exists())
        return configured;

    QStringList versions = includeRoot.entryList(QDir::Dirs | QDir::NoDotAndDotDot);
    std::sort(versions.begin(), versions.end(), [](const QString& left, const QString& right) {
        return QVersionNumber::fromString(left) > QVersionNumber::fromString(right);
    });
    for (const QString& version : versions) {
        const QDir versionDirectory(includeRoot.filePath(version));
        if (versionDirectory.exists(QStringLiteral("ucrt"))
            && versionDirectory.exists(QStringLiteral("shared"))
            && versionDirectory.exists(QStringLiteral("um"))) {
            return version;
        }
    }
    return {};
}

std::optional<MsvcToolchainEnvironment> discoverMsvcToolchain(const QString& compiler)
{
    if (compiler.isEmpty()
        || !compiler.endsWith(QStringLiteral("cl.exe"), Qt::CaseInsensitive)) {
        return std::nullopt;
    }

    QDir msvcVersionDirectory(QFileInfo(compiler).absolutePath());
    if (!msvcVersionDirectory.cdUp() || !msvcVersionDirectory.cdUp()
        || !msvcVersionDirectory.cdUp()) {
        return std::nullopt;
    }
    const QString msvcInclude = msvcVersionDirectory.filePath(QStringLiteral("include"));
    const QString msvcLibrary = msvcVersionDirectory.filePath(QStringLiteral("lib/x64"));
    if (!QDir(msvcInclude).exists() || !QDir(msvcLibrary).exists())
        return std::nullopt;

    MsvcToolchainEnvironment result{QProcessEnvironment::systemEnvironment(), {}, {}};
    const QString sdkRoot = windowsKitRoot();
    if (sdkRoot.isEmpty())
        return result;
    const QString sdkVersion = newestWindowsKitVersion(sdkRoot);
    if (sdkVersion.isEmpty())
        return result;

    const QDir sdk(sdkRoot);
    const QString sdkInclude = sdk.filePath(QStringLiteral("Include/%1").arg(sdkVersion));
    const QString sdkLibrary = sdk.filePath(QStringLiteral("Lib/%1").arg(sdkVersion));
    const QString sdkBin = sdk.filePath(QStringLiteral("bin/%1/x64").arg(sdkVersion));
    prependEnvironmentPaths(result.environment, QStringLiteral("PATH"),
                            {QFileInfo(compiler).absolutePath(), sdkBin});
    prependEnvironmentPaths(result.environment, QStringLiteral("INCLUDE"), {
        msvcInclude,
        QDir(sdkInclude).filePath(QStringLiteral("ucrt")),
        QDir(sdkInclude).filePath(QStringLiteral("shared")),
        QDir(sdkInclude).filePath(QStringLiteral("um")),
        QDir(sdkInclude).filePath(QStringLiteral("winrt"))
    });
    prependEnvironmentPaths(result.environment, QStringLiteral("LIB"), {
        msvcLibrary,
        QDir(sdkLibrary).filePath(QStringLiteral("ucrt/x64")),
        QDir(sdkLibrary).filePath(QStringLiteral("um/x64"))
    });

    const QString rc = QDir(sdkBin).filePath(QStringLiteral("rc.exe"));
    const QString mt = QDir(sdkBin).filePath(QStringLiteral("mt.exe"));
    if (QFile::exists(rc))
        result.resourceCompiler = rc;
    if (QFile::exists(mt))
        result.manifestTool = mt;
    return result;
}
} // namespace

MainWindow::MainWindow(QWidget* parent) : QMainWindow(parent)
{
    setWindowTitle(QStringLiteral("C++ 数据结构与算法工作台"));
    resize(1480, 920);
    setMinimumSize(1120, 720);
    buildUi();

    connect(&process_, &QProcess::readyReadStandardOutput, this, [this] {
        handleOutput(process_.readAllStandardOutput(), false);
    });
    connect(&process_, &QProcess::readyReadStandardError, this, [this] {
        handleOutput(process_.readAllStandardError(), true);
    });
    connect(&process_, &QProcess::finished, this,
            [this](int exitCode, QProcess::ExitStatus status) {
                handleProcessFinished(exitCode, status);
            });
    connect(&process_, &QProcess::errorOccurred, this, [this](QProcess::ProcessError error) {
        if (error == QProcess::FailedToStart) {
            appendLog(QStringLiteral("无法启动程序：%1").arg(process_.errorString()));
            outputTabs_->setCurrentWidget(buildLog_);
            statusLabel_->setText(QStringLiteral("启动失败，详情见运行日志"));
            setBusy(false);
        }
    });
    connect(&playbackTimer_, &QTimer::timeout, this, &MainWindow::stepFrame);
    loadExampleCode();
}

MainWindow::~MainWindow()
{
    saveCode();
    process_.disconnect(this);
    if (process_.state() != QProcess::NotRunning) {
        process_.kill();
        process_.waitForFinished();
    }
}

void MainWindow::buildUi()
{
    auto* root = new QWidget(this);
    auto* layout = new QVBoxLayout(root);
    layout->setContentsMargins(0, 0, 0, 0);
    layout->setSpacing(0);

    auto* toolbar = new QWidget(root);
    toolbar->setObjectName(QStringLiteral("toolbar"));
    auto* controls = new QHBoxLayout(toolbar);
    controls->setContentsMargins(12, 8, 12, 8);
    algorithmPicker_ = new QComboBox;
    algorithmPicker_->addItems({QStringLiteral("二叉搜索树 · 插入节点"),
                                QStringLiteral("二叉搜索树 · 查找路径"),
                                QStringLiteral("插入排序 · 比较交换"),
                                QStringLiteral("图 · BFS 队列"),
                                QStringLiteral("数组 · 线性查找"),
                                QStringLiteral("数组 · 二分查找"),
                                QStringLiteral("排序 · 自底向上归并"),
                                QStringLiteral("线性结构 · 括号栈"),
                                QStringLiteral("线性结构 · 环形队列"),
                                QStringLiteral("动态规划 · LCS"),
                                QStringLiteral("动态规划 · 0/1 背包"),
                                QStringLiteral("哈希表 · 开放寻址"),
                                QStringLiteral("堆 · 最小堆"),
                                QStringLiteral("树 · AVL 插入与旋转"),
                                QStringLiteral("图 · 拓扑排序"),
                                QStringLiteral("图 · Dijkstra 最短路"),
                                QStringLiteral("查找 · 二分重复值与边界"),
                                QStringLiteral("排序 · 稳定记录与比较次数"),
                                QStringLiteral("线性结构 · 队列接口与异常"),
                                QStringLiteral("树 · BST 删除与 AVL 高度对比"),
                                QStringLiteral("图 · DFS 与连通分量"),
                                QStringLiteral("图 · Bellman-Ford 负权边"),
                                QStringLiteral("动态规划 · LCS 恢复序列"),
                                QStringLiteral("动态规划 · 背包恢复方案"),
                                QStringLiteral("动态规划 · 找零贪心反例"),
                                QStringLiteral("测试 · 随机对拍与边界用例")});
    algorithmPicker_->setMinimumWidth(240);
    valueInput_ = new QSpinBox;
    valueInput_->setRange(-999, 999);
    valueInput_->setValue(5);
    valueInput_->setAccessibleName(QStringLiteral("节点或查找值"));
    runButton_ = new QPushButton(QStringLiteral("编译并运行"));
    stepButton_ = new QPushButton(QStringLiteral("单步"));
    playButton_ = new QPushButton(QStringLiteral("播放"));
    resetButton_ = new QPushButton(QStringLiteral("重置示例"));
    auto* speed = new QSpinBox;
    speed->setRange(100, 2000);
    speed->setSingleStep(100);
    speed->setValue(650);
    speed->setSuffix(QStringLiteral(" ms/步"));

    controls->addWidget(new QLabel(QStringLiteral("算法")));
    controls->addWidget(algorithmPicker_);
    controls->addWidget(new QLabel(QStringLiteral("节点 / 查找值")));
    controls->addWidget(valueInput_);
    controls->addWidget(runButton_);
    controls->addWidget(stepButton_);
    controls->addWidget(playButton_);
    controls->addWidget(resetButton_);
    controls->addStretch();
    controls->addWidget(new QLabel(QStringLiteral("速度")));
    controls->addWidget(speed);
    layout->addWidget(toolbar);

    auto* workspace = new QSplitter(Qt::Horizontal, root);
    auto* codePanel = new QWidget(workspace);
    auto* codeLayout = new QVBoxLayout(codePanel);
    codeLayout->setContentsMargins(10, 10, 6, 10);
    auto* codeTitle = new QLabel(QStringLiteral("算法代码 · 可以直接修改"));
    codeTitle->setObjectName(QStringLiteral("panelTitle"));
    codeEditor_ = new CodeEditor;
    codeEditor_->setObjectName(QStringLiteral("codeEditor"));
    codeEditor_->setLineWrapMode(QPlainTextEdit::NoWrap);
    codeEditor_->setTabStopDistance(codeEditor_->fontMetrics().horizontalAdvance(QLatin1Char(' ')) * 4);
    codeEditor_->setPlaceholderText(QStringLiteral("此处的 C++ 源码会被实际编译和执行。"));
    codeLayout->addWidget(codeTitle);
    codeLayout->addWidget(codeEditor_, 1);

    auto* visualPanel = new QWidget(workspace);
    auto* visualLayout = new QVBoxLayout(visualPanel);
    visualLayout->setContentsMargins(6, 10, 10, 10);
    statusLabel_ = new QLabel(QStringLiteral("运行代码后可单步查看数据结构变化。"));
    statusLabel_->setObjectName(QStringLiteral("statusLabel"));
    canvas_ = new VisualCanvas;
    eventLog_ = new QListWidget;
    eventLog_->setObjectName(QStringLiteral("eventLog"));
    buildLog_ = new QPlainTextEdit;
    buildLog_->setReadOnly(true);
    buildLog_->setMaximumBlockCount(1000);
    outputTabs_ = new QTabWidget;
    outputTabs_->addTab(eventLog_, QStringLiteral("执行步骤"));
    outputTabs_->addTab(buildLog_, QStringLiteral("构建与运行日志"));
    outputTabs_->setMinimumHeight(150);
    timeline_ = new QSlider(Qt::Horizontal);
    timeline_->setRange(0, 0);
    timeline_->setEnabled(false);
    timeline_->setAccessibleName(QStringLiteral("执行时间线"));
    visualLayout->addWidget(statusLabel_);
    visualLayout->addWidget(canvas_, 1);
    visualLayout->addWidget(timeline_);
    visualLayout->addWidget(outputTabs_);
    workspace->addWidget(codePanel);
    workspace->addWidget(visualPanel);
    workspace->setStretchFactor(0, 1);
    workspace->setStretchFactor(1, 1);
    workspace->setSizes({650, 760});
    layout->addWidget(workspace, 1);
    setCentralWidget(root);

    setStyleSheet(QStringLiteral(R"css(
        QMainWindow, QWidget { background: #252526; color: #e7e7ed; font-family: "Segoe UI", "Microsoft YaHei UI"; }
        #toolbar { background: #2d2d30; border-bottom: 1px solid #414146; }
        #panelTitle { color: #f1f1f5; font-weight: 600; padding: 3px; }
        #statusLabel { background: #302942; border: 1px solid #564768; border-radius: 3px; padding: 9px; }
        QComboBox, QSpinBox, QPushButton { background: #333337; border: 1px solid #505057; border-radius: 3px; padding: 5px 9px; }
        QPushButton:hover:enabled { background: #45404f; border-color: #a78bfa; }
        QPushButton:disabled { color: #85858e; }
        QPlainTextEdit#codeEditor, QListWidget#eventLog { background: #1e1e1e; border: 1px solid #414146; selection-background-color: #463761; }
        QPlainTextEdit#codeEditor { font-family: "Cascadia Mono", "Consolas"; font-size: 10pt; }
        QSlider::groove:horizontal { background: #44444a; height: 4px; }
        QSlider::handle:horizontal { background: #b59ae8; width: 12px; margin: -5px 0; border-radius: 6px; }
    )css"));

    connect(algorithmPicker_, &QComboBox::currentTextChanged, this, [this] {
        loadExampleCode();
    });
    connect(runButton_, &QPushButton::clicked, this, &MainWindow::startRun);
    connect(stepButton_, &QPushButton::clicked, this, [this] {
        stopPlayback();
        stepFrame();
    });
    connect(playButton_, &QPushButton::clicked, this, &MainWindow::togglePlayback);
    connect(resetButton_, &QPushButton::clicked, this, [this] {
        codeEditor_->setPlainText(exampleCode(currentAlgorithm()));
        saveCode();
        resetView();
    });
    connect(speed, qOverload<int>(&QSpinBox::valueChanged), this,
            [this](int interval) { playbackTimer_.setInterval(interval); });
    playbackTimer_.setInterval(speed->value());
    connect(timeline_, &QSlider::valueChanged, this, [this](int index) {
        stopPlayback();
        showFrame(index);
    });
    connect(eventLog_, &QListWidget::currentRowChanged, this, [this](int index) {
        stopPlayback();
        showFrame(index);
    });
}

QString MainWindow::currentAlgorithm() const
{
    return algorithmPicker_->currentText();
}

QString MainWindow::exampleCode(const QString& algorithm) const
{
    QFile file(packagedExercisePath(algorithm));
    return file.open(QIODevice::ReadOnly) ? QString::fromUtf8(file.readAll()) : QString{};
}

QString MainWindow::legacyExampleCode(const QString& algorithm) const
{
    const int index = algorithmPicker_->findText(algorithm);
    if (index == 0) {
        return QStringLiteral(R"cpp(#include "trace_api.hpp"

int main()
{
    trace::Tree tree;

    // 依次插入：每次比较会被追踪，最终节点会显示它的父节点与左右位置。
    for (int value : {8, 3, 10, 1, 6, 14, 4, 7, 13})
        tree.insert(value);

    // 这个占位数会取顶部的“节点 / 查找值”输入。
    tree.insert(@NODE_VALUE@);
}
)cpp");
    }
    if (index == 1) {
        return QStringLiteral(R"cpp(#include "trace_api.hpp"

int main()
{
    trace::Tree tree;
    for (int value : {8, 3, 10, 1, 6, 14, 4, 7, 13})
        tree.insert(value);

    // find 会逐个发出比较节点，视图高亮实际搜索路径。
    tree.find(@NODE_VALUE@);
}
)cpp");
    }
    if (index == 2) {
        return QStringLiteral(R"cpp(#include "trace_api.hpp"

int main()
{
    trace::Array values({8, -2, 8, 0, 5, 1, -9});
    // 每次相邻比较和交换都会发出一帧。
    values.insertionSort();
}
)cpp");
    }
    if (index == 3) {
        return QStringLiteral(R"cpp(#include "trace_api.hpp"

int main()
{
    trace::Graph graph({{1, 2}, {0, 3}, {0, 3, 4}, {1, 2}, {2}, {}});
    // BFS 每步都会显示当前节点、已访问集合和待处理队列。
    graph.breadthFirstSearch(0);
}
)cpp");
    }
    return {};
}

QString MainWindow::packagedExercisePath(const QString& algorithm) const
{
    static const QStringList files{
        QStringLiteral("00_bst_insert.cpp"),
        QStringLiteral("01_bst_search.cpp"),
        QStringLiteral("02_insertion_sort.cpp"),
        QStringLiteral("03_bfs.cpp"),
        QStringLiteral("04_linear_search.cpp"),
        QStringLiteral("05_binary_search.cpp"),
        QStringLiteral("06_merge_sort.cpp"),
        QStringLiteral("07_bracket_stack.cpp"),
        QStringLiteral("08_ring_queue.cpp"),
        QStringLiteral("09_lcs.cpp"),
        QStringLiteral("10_knapsack.cpp"),
        QStringLiteral("11_open_addressing_hash.cpp"),
        QStringLiteral("12_min_heap.cpp"),
        QStringLiteral("13_avl_insert.cpp"),
        QStringLiteral("14_topological_sort.cpp"),
        QStringLiteral("15_dijkstra.cpp"),
        QStringLiteral("16_binary_search_duplicates.cpp"),
        QStringLiteral("17_stable_records.cpp"),
        QStringLiteral("18_ring_queue_full.cpp"),
        QStringLiteral("19_bst_delete_and_height.cpp"),
        QStringLiteral("20_dfs_components.cpp"),
        QStringLiteral("21_bellman_ford.cpp"),
        QStringLiteral("22_lcs_reconstruct.cpp"),
        QStringLiteral("23_knapsack_reconstruct.cpp"),
        QStringLiteral("24_coin_change.cpp"),
        QStringLiteral("25_randomized_checks.cpp")};
    const int index = algorithmPicker_->findText(algorithm);
    if (index < 0 || index >= files.size())
        return {};
    return QDir(QStringLiteral(DSA_SOURCE_ROOT)).filePath(
        QStringLiteral("workbench/exercises/") + files.at(index));
}

void MainWindow::loadExampleCode()
{
    if (!loadedAlgorithm_.isEmpty())
        saveCode();
    loadedAlgorithm_ = currentAlgorithm();
    QFile file(codePath(loadedAlgorithm_));
    QString source = exampleCode(loadedAlgorithm_);
    if (file.open(QIODevice::ReadOnly)) {
        const QString savedCode = QString::fromUtf8(file.readAll());
        const QString legacySource = legacyExampleCode(loadedAlgorithm_);
        QString withoutExplanatoryComments = source;
        static const QStringList explanatoryComments{
            QStringLiteral("// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。"),
            QStringLiteral("// trace_api.hpp 提供工作台的可视化辅助接口。"),
            QStringLiteral("// TreeNode 表示一个树节点，left/right 保存子节点在 nodes 里的下标。"),
            QStringLiteral("// 把当前树的快照发给工作台画布。root 是根节点下标，-1 表示暂时没有活动节点。"),
            QStringLiteral("// current 是本轮正在比较的节点下标，画布会将它高亮显示。")
        };
        for (const QString& comment : explanatoryComments) {
            const QRegularExpression commentLine(
                QStringLiteral("(?m)^") + QRegularExpression::escape(comment)
                + QStringLiteral("\\r?\\n"));
            withoutExplanatoryComments.remove(commentLine);
        }

        const bool matchesOlderStarter = savedCode.trimmed()
            == withoutExplanatoryComments.trimmed();
        const bool matchesLegacyStarter = !legacySource.isEmpty()
            && savedCode.trimmed() == legacySource.trimmed();
        if (!matchesOlderStarter && !matchesLegacyStarter)
            source = savedCode;
    }
    codeEditor_->setPlainText(source);
    resetView();
}

QString MainWindow::codePath(const QString& algorithm) const
{
    return QDir(QStandardPaths::writableLocation(QStandardPaths::AppDataLocation))
        .filePath(QStringLiteral("exercises/algorithm_%1.cpp")
                      .arg(algorithmPicker_->findText(algorithm)));
}

void MainWindow::saveCode()
{
    if (loadedAlgorithm_.isEmpty())
        return;
    writeTextFile(codePath(loadedAlgorithm_), codeEditor_->toPlainText());
}

QString MainWindow::runnerRoot() const
{
    return QDir(QStandardPaths::writableLocation(QStandardPaths::AppLocalDataLocation))
        .filePath(QStringLiteral("runner/algorithm_%1").arg(algorithmPicker_->currentIndex()));
}

bool MainWindow::writeTextFile(const QString& path, const QString& contents) const
{
    if (!QDir().mkpath(QFileInfo(path).absolutePath()))
        return false;
    QSaveFile file(path);
    if (!file.open(QIODevice::WriteOnly))
        return false;
    const QByteArray bytes = contents.toUtf8();
    return file.write(bytes) == bytes.size() && file.commit();
}

bool MainWindow::prepareRunner()
{
    activeRunRoot_ = runnerRoot();
    QString buildVariant = QStringLiteral(DSA_GENERATOR).trimmed().toLower();
    if (buildVariant.isEmpty())
        buildVariant = QStringLiteral("default");
    buildVariant.replace(QRegularExpression(QStringLiteral("[^a-z0-9_.-]+")),
                         QStringLiteral("_"));

    const QString platform = QStringLiteral(DSA_GENERATOR_PLATFORM).trimmed().toLower();
    if (!platform.isEmpty()) {
        QString safePlatform = platform;
        safePlatform.replace(QRegularExpression(QStringLiteral("[^a-z0-9_.-]+")),
                             QStringLiteral("_"));
        buildVariant += QStringLiteral("-") + safePlatform;
    }

    const QString toolset = QStringLiteral(DSA_GENERATOR_TOOLSET).trimmed().toLower();
    if (!toolset.isEmpty()) {
        QString safeToolset = toolset;
        safeToolset.replace(QRegularExpression(QStringLiteral("[^a-z0-9_.-]+")),
                            QStringLiteral("_"));
        buildVariant += QStringLiteral("-") + safeToolset;
    }

    activeBuildRoot_ = QDir(activeRunRoot_).filePath(
        QStringLiteral("build/") + buildVariant);
    QString source = codeEditor_->toPlainText();
    source.replace(QStringLiteral("@NODE_VALUE@"), QString::number(valueInput_->value()));

    const QString cmake = QStringLiteral(
        "cmake_minimum_required(VERSION 3.20)\n"
        "project(DsaTraceRunner LANGUAGES CXX)\n"
        "set(CMAKE_CXX_STANDARD 20)\n"
        "set(CMAKE_CXX_STANDARD_REQUIRED ON)\n"
        "add_executable(dsa_trace main.cpp)\n"
        "set_target_properties(dsa_trace PROPERTIES\n"
        "    RUNTIME_OUTPUT_DIRECTORY \"${CMAKE_BINARY_DIR}/bin/$<CONFIG>\")\n"
        "target_include_directories(dsa_trace PRIVATE \"%1/workbench/src\")\n"
        "if(MSVC)\n"
        "    target_compile_options(dsa_trace PRIVATE /utf-8 /Zc:__cplusplus)\n"
        "endif()\n");
    const QString sourceRoot = QDir(QStringLiteral(DSA_SOURCE_ROOT)).absolutePath();
    return writeTextFile(QDir(activeRunRoot_).filePath(QStringLiteral("main.cpp")), source)
        && writeTextFile(QDir(activeRunRoot_).filePath(QStringLiteral("CMakeLists.txt")),
                         cmake.arg(sourceRoot));
}

void MainWindow::startRun()
{
    if (process_.state() != QProcess::NotRunning)
        return;
    resetView();
    saveCode();
    if (!prepareRunner()) {
        appendLog(QStringLiteral("无法生成临时运行工程。"));
        outputTabs_->setCurrentWidget(buildLog_);
        return;
    }

    QStringList arguments{QStringLiteral("-S"), activeRunRoot_,
                          QStringLiteral("-B"), activeBuildRoot_};
    const QString generator = QStringLiteral(DSA_GENERATOR);
    if (!generator.isEmpty())
        arguments << QStringLiteral("-G") << generator;
    const QString platform = QStringLiteral(DSA_GENERATOR_PLATFORM);
    if (!platform.isEmpty())
        arguments << QStringLiteral("-A") << platform;
    const QString toolset = QStringLiteral(DSA_GENERATOR_TOOLSET);
    if (!toolset.isEmpty())
        arguments << QStringLiteral("-T") << toolset;
    const bool multiConfig = generator.startsWith(QStringLiteral("Visual Studio"),
                                                   Qt::CaseInsensitive);
    if (!multiConfig)
        arguments << QStringLiteral("-DCMAKE_BUILD_TYPE=Debug");
    const QString compiler = QStringLiteral(DSA_CXX_COMPILER);
    if (!compiler.isEmpty())
        arguments << QStringLiteral("-DCMAKE_CXX_COMPILER=") + compiler;
    const QString makeProgram = QStringLiteral(DSA_MAKE_PROGRAM);
    if (!makeProgram.isEmpty() && generator.contains(QStringLiteral("Ninja"), Qt::CaseInsensitive))
        arguments << QStringLiteral("-DCMAKE_MAKE_PROGRAM=") + makeProgram;

    QProcessEnvironment processEnvironment = QProcessEnvironment::systemEnvironment();
    if (const auto msvc = discoverMsvcToolchain(compiler)) {
        processEnvironment = msvc->environment;
        if (!msvc->resourceCompiler.isEmpty())
            arguments << QStringLiteral("-DCMAKE_RC_COMPILER=") + msvc->resourceCompiler;
        if (!msvc->manifestTool.isEmpty())
            arguments << QStringLiteral("-DCMAKE_MT=") + msvc->manifestTool;
    }
    process_.setProcessEnvironment(processEnvironment);

    setBusy(true);
    buildLog_->clear();
    outputTabs_->setCurrentWidget(buildLog_);
    appendLog(QStringLiteral("CMake 配置中…"));
    startProcess(ProcessStep::Configure, arguments);
}

void MainWindow::startProcess(ProcessStep step, const QStringList& arguments)
{
    processStep_ = step;
    QString executable = QStringLiteral(DSA_CMAKE_COMMAND);
    if (step == ProcessStep::Execute) {
#ifdef Q_OS_WIN
        executable = QDir(activeBuildRoot_).filePath(QStringLiteral("bin/Debug/dsa_trace.exe"));
#else
        executable = QDir(activeBuildRoot_).filePath(QStringLiteral("bin/Debug/dsa_trace"));
#endif
    }
    process_.setWorkingDirectory(activeRunRoot_);
    process_.start(executable, arguments);
}

void MainWindow::handleOutput(const QByteArray& bytes, bool errorStream)
{
    if (processStep_ != ProcessStep::Execute) {
        pendingBuildOutput_ += bytes;
        qsizetype newline = pendingBuildOutput_.indexOf('\n');
        while (newline >= 0) {
            const QByteArray line = pendingBuildOutput_.left(newline).trimmed();
            pendingBuildOutput_.remove(0, newline + 1);
            if (!line.isEmpty())
                appendLog(QString::fromLocal8Bit(line));
            newline = pendingBuildOutput_.indexOf('\n');
        }
        return;
    }
    if (errorStream) {
        for (const QString& line : QString::fromLocal8Bit(bytes).split(QLatin1Char('\n'), Qt::SkipEmptyParts))
            appendLog(line.trimmed());
        return;
    }

    pendingOutput_ += bytes;
    qsizetype newline = pendingOutput_.indexOf('\n');
    while (newline >= 0) {
        const QByteArray line = pendingOutput_.left(newline).trimmed();
        pendingOutput_.remove(0, newline + 1);
        if (line.startsWith("TRACE "))
            parseTraceLine(line.mid(6));
        else if (!line.isEmpty())
            appendLog(QString::fromUtf8(line));
        newline = pendingOutput_.indexOf('\n');
    }
}

void MainWindow::parseTraceLine(const QByteArray& line)
{
    QJsonParseError error;
    const QJsonDocument document = QJsonDocument::fromJson(line, &error);
    if (error.error != QJsonParseError::NoError || !document.isObject()) {
        appendLog(QStringLiteral("无法解析执行快照：%1").arg(error.errorString()));
        outputTabs_->setCurrentWidget(buildLog_);
        return;
    }
    const QJsonObject frame = document.object();
    frames_.push_back(frame);
    eventLog_->addItem(QStringLiteral("%1  %2")
        .arg(eventLog_->count() + 1, 3, 10, QLatin1Char('0'))
        .arg(frame.value(QStringLiteral("message")).toString()));
    timeline_->setEnabled(true);
    timeline_->setRange(0, static_cast<int>(frames_.size()) - 1);
    showFrame(static_cast<int>(frames_.size()) - 1);
}

void MainWindow::handleProcessFinished(int exitCode, QProcess::ExitStatus status)
{
    if (!pendingBuildOutput_.trimmed().isEmpty()) {
        appendLog(QString::fromLocal8Bit(pendingBuildOutput_.trimmed()));
        pendingBuildOutput_.clear();
    }
    if (processStep_ == ProcessStep::Configure && status == QProcess::NormalExit && exitCode == 0) {
        appendLog(QStringLiteral("配置完成，编译用户代码…"));
        startProcess(ProcessStep::Build, {QStringLiteral("--build"), activeBuildRoot_,
            QStringLiteral("--config"), QStringLiteral("Debug"), QStringLiteral("--parallel"), QStringLiteral("2")});
        return;
    }
    if (processStep_ == ProcessStep::Build && status == QProcess::NormalExit && exitCode == 0) {
        appendLog(QStringLiteral("编译通过，启动算法…"));
        eventLog_->clear();
        outputTabs_->setCurrentWidget(eventLog_);
        startProcess(ProcessStep::Execute, {});
        return;
    }
    if (!pendingOutput_.trimmed().isEmpty() && pendingOutput_.trimmed().startsWith("TRACE "))
        parseTraceLine(pendingOutput_.trimmed().mid(6));
    pendingOutput_.clear();
    if (processStep_ == ProcessStep::Execute && status == QProcess::NormalExit && exitCode == 0) {
        appendLog(QStringLiteral("算法执行完成。可用单步或播放回看全部帧。"));
        outputTabs_->setCurrentWidget(eventLog_);
        statusLabel_->setText(QStringLiteral("共捕获 %1 个执行步骤").arg(frames_.size()));
    } else {
        appendLog(QStringLiteral("运行失败，退出码 %1。请查看构建与运行日志。")
            .arg(exitCode));
        outputTabs_->setCurrentWidget(buildLog_);
    }
    setBusy(false);
}

void MainWindow::stepFrame()
{
    if (frames_.empty()) {
        stopPlayback();
        return;
    }
    const int nextFrame = timeline_->value() + 1;
    if (nextFrame >= static_cast<int>(frames_.size())) {
        stopPlayback();
        return;
    }
    showFrame(nextFrame);
}

void MainWindow::togglePlayback()
{
    if (playbackTimer_.isActive()) {
        stopPlayback();
        return;
    }
    if (!frames_.empty()) {
        if (timeline_->value() >= static_cast<int>(frames_.size()) - 1)
            showFrame(0);
        playButton_->setText(QStringLiteral("暂停"));
        playbackTimer_.start();
        stepFrame();
    }
}

void MainWindow::showFrame(int index)
{
    if (index < 0 || index >= static_cast<int>(frames_.size()))
        return;
    const auto& frame = frames_[static_cast<std::size_t>(index)];
    canvas_->setFrame(frame);
    statusLabel_->setText(QStringLiteral("第 %1 / %2 步 · %3")
        .arg(index + 1).arg(frames_.size())
        .arg(frame.value(QStringLiteral("message")).toString()));
    const QSignalBlocker timelineBlocker(timeline_);
    timeline_->setValue(index);
    const QSignalBlocker eventLogBlocker(eventLog_);
    eventLog_->setCurrentRow(index);
}

void MainWindow::stopPlayback()
{
    playbackTimer_.stop();
    playButton_->setText(QStringLiteral("播放"));
}

void MainWindow::appendLog(const QString& message)
{
    if (!message.isEmpty()) {
        buildLog_->appendPlainText(message);
    }
}

void MainWindow::setBusy(bool busy)
{
    algorithmPicker_->setEnabled(!busy);
    valueInput_->setEnabled(!busy);
    runButton_->setEnabled(!busy);
    stepButton_->setEnabled(!busy);
    resetButton_->setEnabled(!busy);
    if (busy)
        statusLabel_->setText(QStringLiteral("正在编译并执行当前编辑器中的代码…"));
}

void MainWindow::resetView()
{
    playbackTimer_.stop();
    playButton_->setText(QStringLiteral("播放"));
    frames_.clear();
    pendingOutput_.clear();
    pendingBuildOutput_.clear();
    eventLog_->clear();
    canvas_->clear();
    const QSignalBlocker timelineBlocker(timeline_);
    timeline_->setRange(0, 0);
    timeline_->setValue(0);
    timeline_->setEnabled(false);
    statusLabel_->setText(QStringLiteral("修改代码后点击“编译并运行”。"));
}
