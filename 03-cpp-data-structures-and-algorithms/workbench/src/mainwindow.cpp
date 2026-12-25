#include "mainwindow.hpp"
#include "code_editor.hpp"
#include "curriculum.hpp"
#include "visual_canvas.hpp"
#include "../../../common/qt_msvc_environment.hpp"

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
#include <QTextBlock>
#include <QVBoxLayout>
#ifdef Q_OS_WIN
#include <qt_windows.h>
#endif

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

MainWindow::MainWindow(QWidget* parent) : QMainWindow(parent)
{
    setWindowTitle(QStringLiteral("C++ 数据结构与算法工作台"));
    resize(1480, 920);
    setMinimumSize(1120, 720);
    buildUi();

#ifdef Q_OS_WIN
    process_.setCreateProcessArgumentsModifier([](QProcess::CreateProcessArguments* args) {
        args->flags |= CREATE_NO_WINDOW;
    });
#endif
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
    loadChapter(0);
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

    auto* navigation = new QWidget(root);
    navigation->setObjectName(QStringLiteral("lessonNavigation"));
    auto* navigationLayout = new QHBoxLayout(navigation);
    navigationLayout->setContentsMargins(12, 8, 12, 8);
    chapterPicker_ = new QComboBox;
    chapterPicker_->setObjectName(QStringLiteral("chapterPicker"));
    chapterPicker_->setAccessibleName(QStringLiteral("章节"));
    for (qsizetype index = 0; index < curriculum::chapters.size(); ++index) {
        chapterPicker_->addItem(QStringLiteral("%1 · %2").arg(index + 1)
                                    .arg(QString::fromUtf8(curriculum::chapters.at(index).title)));
    }
    lessonPicker_ = new QComboBox;
    lessonPicker_->setObjectName(QStringLiteral("lessonPicker"));
    lessonPicker_->setAccessibleName(QStringLiteral("本章课时"));
    lessonPicker_->setSizeAdjustPolicy(QComboBox::AdjustToMinimumContentsLengthWithIcon);
    lessonPicker_->setMinimumContentsLength(18);
    previousLessonButton_ = new QPushButton(QStringLiteral("上一课"));
    nextLessonButton_ = new QPushButton(QStringLiteral("下一课"));
    navigationLayout->addWidget(chapterPicker_);
    navigationLayout->addWidget(lessonPicker_, 1);
    navigationLayout->addWidget(previousLessonButton_);
    navigationLayout->addWidget(nextLessonButton_);
    layout->addWidget(navigation);

    lessonGuide_ = new QLabel;
    lessonGuide_->setObjectName(QStringLiteral("lessonGuide"));
    lessonGuide_->setTextFormat(Qt::RichText);
    lessonGuide_->setWordWrap(true);
    lessonGuide_->setTextInteractionFlags(Qt::TextBrowserInteraction);
    connect(lessonGuide_, &QLabel::linkActivated, this, [this](const QString& link) {
        if (processStep_ != ProcessStep::None)
            return;
        bool valid = false;
        const int target = link.toInt(&valid);
        if (!valid)
            return;
        for (qsizetype chapter = 0; chapter < curriculum::chapters.size(); ++chapter) {
            const auto& lessons = curriculum::chapters.at(chapter).lessons;
            for (qsizetype index = 0; index < lessons.size(); ++index) {
                if (lessons.at(index).id() == target) {
                    const QSignalBlocker blockChapterSignals(chapterPicker_);
                    chapterPicker_->setCurrentIndex(static_cast<int>(chapter));
                    loadChapter(static_cast<int>(chapter), static_cast<int>(index));
                    return;
                }
            }
        }
    });
    layout->addWidget(lessonGuide_);

    auto* toolbar = new QWidget(root);
    toolbar->setObjectName(QStringLiteral("toolbar"));
    auto* controls = new QHBoxLayout(toolbar);
    controls->setContentsMargins(12, 8, 12, 8);
    valueInput_ = new QSpinBox;
    valueInput_->setRange(-999, 999);
    valueInput_->setValue(5);
    valueInput_->setAccessibleName(QStringLiteral("节点或查找值"));
    runButton_ = new QPushButton(QStringLiteral("编译并运行"));
    runButton_->setObjectName(QStringLiteral("runExercise"));
    backButton_ = new QPushButton(QStringLiteral("上一步"));
    stepButton_ = new QPushButton(QStringLiteral("下一步"));
    playButton_ = new QPushButton(QStringLiteral("播放"));
    sourceButton_ = new QPushButton(QStringLiteral("定位代码"));
    sourceButton_->setObjectName(QStringLiteral("locateTraceSource"));
    resetButton_ = new QPushButton(QStringLiteral("重置本课代码"));
    auto* speed = new QSpinBox;
    speed->setRange(100, 2000);
    speed->setSingleStep(100);
    speed->setValue(650);
    speed->setSuffix(QStringLiteral(" ms/步"));

    auto* inputLabel = new QLabel(QStringLiteral("练习输入值"));
    inputLabel->setBuddy(valueInput_);
    controls->addWidget(inputLabel);
    controls->addWidget(valueInput_);
    controls->addWidget(runButton_);
    controls->addWidget(backButton_);
    controls->addWidget(stepButton_);
    controls->addWidget(playButton_);
    controls->addWidget(sourceButton_);
    controls->addWidget(resetButton_);
    controls->addStretch();
    controls->addWidget(new QLabel(QStringLiteral("速度")));
    controls->addWidget(speed);
    layout->addWidget(toolbar);

    auto* workspace = new QSplitter(Qt::Horizontal, root);
    auto* codePanel = new QWidget(workspace);
    auto* codeLayout = new QVBoxLayout(codePanel);
    codeLayout->setContentsMargins(10, 10, 6, 10);
    auto* codeTitle = new QLabel(QStringLiteral("本课代码 · Ctrl+空格补全"));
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
    statusLabel_->setWordWrap(true);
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
        #toolbar, #lessonNavigation { background: #2d2d30; border-bottom: 1px solid #414146; }
        #lessonGuide { background: #302942; border-bottom: 1px solid #564768; padding: 9px 14px; }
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

    connect(chapterPicker_, &QComboBox::currentIndexChanged, this, [this](int index) {
        loadChapter(index);
    });
    connect(lessonPicker_, &QComboBox::currentIndexChanged, this, [this] {
        loadExampleCode();
    });
    connect(codeEditor_, &QPlainTextEdit::textChanged, this, [this] {
        setBusy(!runButton_->isEnabled());
    });
    connect(previousLessonButton_, &QPushButton::clicked, this, [this] { moveLesson(-1); });
    connect(nextLessonButton_, &QPushButton::clicked, this, [this] { moveLesson(1); });
    connect(runButton_, &QPushButton::clicked, this, &MainWindow::startRun);
    connect(stepButton_, &QPushButton::clicked, this, [this] {
        stopPlayback();
        stepFrame();
    });
    connect(playButton_, &QPushButton::clicked, this, &MainWindow::togglePlayback);
    connect(backButton_, &QPushButton::clicked, this, [this] {
        stopPlayback();
        showFrame(timeline_->value() - 1);
    });
    connect(sourceButton_, &QPushButton::clicked, this, [this] {
        stopPlayback();
        const auto block = codeEditor_->document()->findBlockByNumber(sourceLine_ - 1);
        if (!block.isValid())
            return;
        codeEditor_->setTextCursor(QTextCursor(block));
        codeEditor_->centerCursor();
        codeEditor_->setFocus();
    });
    connect(resetButton_, &QPushButton::clicked, this, [this] {
        QTextCursor cursor(codeEditor_->document());
        cursor.select(QTextCursor::Document);
        cursor.insertText(exampleCode());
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

void MainWindow::loadChapter(int chapterIndex, int lessonIndex)
{
    const QSignalBlocker blockLessonSignals(lessonPicker_);
    lessonPicker_->clear();
    const auto& lessons = curriculum::chapters.at(chapterIndex).lessons;
    for (qsizetype index = 0; index < lessons.size(); ++index) {
        lessonPicker_->addItem(QStringLiteral("%1/%2 · %3").arg(index + 1).arg(lessons.size())
                                   .arg(QString::fromUtf8(lessons.at(index).title)));
    }
    lessonPicker_->setCurrentIndex(lessonIndex);
    loadExampleCode();
}

void MainWindow::moveLesson(int offset)
{
    const int lessonIndex = lessonPicker_->currentIndex() + offset;
    if (lessonIndex >= 0 && lessonIndex < lessonPicker_->count()) {
        lessonPicker_->setCurrentIndex(lessonIndex);
        return;
    }

    const int chapterIndex = chapterPicker_->currentIndex() + offset;
    if (chapterIndex < 0 || chapterIndex >= chapterPicker_->count())
        return;
    const QSignalBlocker blockChapterSignals(chapterPicker_);
    chapterPicker_->setCurrentIndex(chapterIndex);
    const auto nextLesson = offset > 0 ? 0 : curriculum::chapters.at(chapterIndex).lessons.size() - 1;
    loadChapter(chapterIndex, static_cast<int>(nextLesson));
}

void MainWindow::updateLessonControls(bool busy)
{
    const int chapterIndex = chapterPicker_->currentIndex();
    const int lessonIndex = lessonPicker_->currentIndex();
    chapterPicker_->setEnabled(!busy);
    lessonPicker_->setEnabled(!busy);
    previousLessonButton_->setEnabled(!busy && (chapterIndex > 0 || lessonIndex > 0));
    nextLessonButton_->setEnabled(!busy && (chapterIndex + 1 < chapterPicker_->count()
                                            || lessonIndex + 1 < lessonPicker_->count()));
    valueInput_->setEnabled(!busy && !codeEditor_->document()
        ->find(QStringLiteral("@NODE_VALUE@"), 0, QTextDocument::FindCaseSensitively).isNull());
}

QString MainWindow::exampleCode() const
{
    const auto& lesson = curriculum::chapters.at(chapterPicker_->currentIndex())
                             .lessons.at(lessonPicker_->currentIndex());
    QFile file(QDir(QStringLiteral(DSA_SOURCE_ROOT)).filePath(
        QStringLiteral("workbench/exercises/") + QString::fromLatin1(lesson.fileName)));
    return file.open(QIODevice::ReadOnly) ? QString::fromUtf8(file.readAll()) : QString{};
}

QString MainWindow::legacyExampleCode(int lessonId) const
{
    if (lessonId == 0) {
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
    if (lessonId == 1) {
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
    if (lessonId == 2) {
        return QStringLiteral(R"cpp(#include "trace_api.hpp"

int main()
{
    trace::Array values({8, -2, 8, 0, 5, 1, -9});
    // 每次相邻比较和交换都会发出一帧。
    values.insertionSort();
}
)cpp");
    }
    if (lessonId == 3) {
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

void MainWindow::loadExampleCode()
{
    saveCode();
    const auto& lesson = curriculum::chapters.at(chapterPicker_->currentIndex())
                             .lessons.at(lessonPicker_->currentIndex());
    loadedLessonId_ = lesson.id();
    QString guide = QStringLiteral("<b>本课目标</b>　%1<br><b>动手试试</b>　%2<br><b>画布观察</b>　%3")
                              .arg(QString::fromUtf8(lesson.goal).toHtmlEscaped(),
                                   QString::fromUtf8(lesson.exercise).toHtmlEscaped(),
                                   QString::fromUtf8(lesson.observation).toHtmlEscaped());
    const auto& chapter = curriculum::chapters.at(chapterPicker_->currentIndex()).lessons;
    const auto addLink = [&guide, &chapter](int index, const QString& label) {
        if (index < 0 || index >= chapter.size())
            return;
        const auto& target = chapter.at(index);
        guide += QStringLiteral("<br><b>%1</b> <a style=\"color:#d1c5ea\" href=\"%2\">%3</a>")
            .arg(label).arg(target.id()).arg(QString::fromUtf8(target.title).toHtmlEscaped());
    };
    addLink(lessonPicker_->currentIndex() - 1, QStringLiteral("回看前一步"));
    addLink(lessonPicker_->currentIndex() + 1, QStringLiteral("接着挑战"));
    lessonGuide_->setText(guide);
    QFile file(codePath(loadedLessonId_));
    QString source = exampleCode();
    if (file.open(QIODevice::ReadOnly)) {
        const QString savedCode = QString::fromUtf8(file.readAll());
        const QString legacySource = legacyExampleCode(loadedLessonId_);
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
    updateLessonControls(false);
    resetView();
}

QString MainWindow::codePath(int lessonId) const
{
    return QDir(QStandardPaths::writableLocation(QStandardPaths::AppDataLocation))
        .filePath(QStringLiteral("exercises/algorithm_%1.cpp").arg(lessonId));
}

void MainWindow::saveCode()
{
    if (loadedLessonId_ < 0 || !codeEditor_->document()->isModified())
        return;
    if (writeTextFile(codePath(loadedLessonId_), codeEditor_->toPlainText()))
        codeEditor_->document()->setModified(false);
}

QString MainWindow::runnerRoot() const
{
    return QDir(QStandardPaths::writableLocation(QStandardPaths::AppLocalDataLocation))
        .filePath(QStringLiteral("runner/algorithm_%1").arg(loadedLessonId_));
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
    runCode_ = codeEditor_->toPlainText();
    QString source = runCode_;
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
    if (const auto msvc = qt_msvc::discoverMsvcToolchain(compiler)) {
        processEnvironment = msvc->environment;
        if (!msvc->resourceCompiler.isEmpty())
            arguments << QStringLiteral("-DCMAKE_RC_COMPILER=") + msvc->resourceCompiler;
        if (!msvc->manifestTool.isEmpty())
            arguments << QStringLiteral("-DCMAKE_MT=") + msvc->manifestTool;
    }
    process_.setProcessEnvironment(processEnvironment);

    setBusy(true);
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
        if (frames_.empty())
            statusLabel_->setText(QStringLiteral("执行完成。调用 trace:: 函数可将步骤发送到画布。"));
        else
            showFrame(0);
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
    }
}

void MainWindow::showFrame(int index)
{
    if (index < 0 || index >= static_cast<int>(frames_.size()))
        return;
    const auto& frame = frames_[static_cast<std::size_t>(index)];
    QJsonObject visualFrame = frame;
    if (frame.value(QStringLiteral("kind")).toString() == QStringLiteral("text")) {
        for (int previous = index - 1; previous >= 0; --previous) {
            const auto& candidate = frames_[static_cast<std::size_t>(previous)];
            if (candidate.value(QStringLiteral("kind")).toString() != QStringLiteral("text")) {
                visualFrame = candidate;
                break;
            }
        }
    }
    canvas_->setFrame(visualFrame);
    sourceLine_ = frame.value(QStringLiteral("line")).toInt();
    statusLabel_->setText(QStringLiteral("第 %1 / %2 步 · %3")
        .arg(index + 1).arg(frames_.size())
        .arg(frame.value(QStringLiteral("message")).toString()));
    const QSignalBlocker timelineBlocker(timeline_);
    timeline_->setValue(index);
    const QSignalBlocker eventLogBlocker(eventLog_);
    eventLog_->setCurrentRow(index);
    eventLog_->scrollToItem(eventLog_->item(index));
    setBusy(!runButton_->isEnabled());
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
    runButton_->setEnabled(!busy);
    updateLessonControls(busy);
    backButton_->setEnabled(!busy && !frames_.empty() && timeline_->value() > 0);
    stepButton_->setEnabled(!busy && timeline_->value() + 1 < static_cast<int>(frames_.size()));
    playButton_->setEnabled(!busy && frames_.size() > 1);
    sourceButton_->setEnabled(!busy && sourceLine_ > 0 && codeEditor_->toPlainText() == runCode_);
    codeEditor_->setReadOnly(busy);
    resetButton_->setEnabled(!busy);
    if (busy)
        statusLabel_->setText(QStringLiteral("正在编译并执行当前编辑器中的代码…"));
}

void MainWindow::resetView()
{
    playbackTimer_.stop();
    playButton_->setText(QStringLiteral("播放"));
    frames_.clear();
    runCode_.clear();
    sourceLine_ = 0;
    pendingOutput_.clear();
    pendingBuildOutput_.clear();
    eventLog_->clear();
    buildLog_->clear();
    outputTabs_->setCurrentWidget(eventLog_);
    canvas_->clear();
    const QSignalBlocker timelineBlocker(timeline_);
    timeline_->setRange(0, 0);
    timeline_->setValue(0);
    timeline_->setEnabled(false);
    statusLabel_->setText(QStringLiteral("修改代码后点击“编译并运行”。"));
    setBusy(false);
}
