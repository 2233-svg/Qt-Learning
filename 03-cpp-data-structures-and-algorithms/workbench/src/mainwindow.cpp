#include "mainwindow.hpp"
#include "code_editor.hpp"
#include "curriculum.hpp"
#include "visual_canvas.hpp"
#include "../../../common/qt_msvc_environment.hpp"
#include "../../../common/qt_workbench_panel.hpp"

#include <QCloseEvent>
#include <QActionGroup>
#include <QComboBox>
#include <QCryptographicHash>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QHash>
#include <QJsonArray>
#include <QJsonDocument>
#include <QKeySequence>
#include <QLabel>
#include <QListWidget>
#include <QMenu>
#include <QPlainTextEdit>
#include <QProcessEnvironment>
#include <QPushButton>
#include <QRegularExpression>
#include <QSaveFile>
#include <QScrollArea>
#include <QSignalBlocker>
#include <QSlider>
#include <QSpinBox>
#include <QSplitter>
#include <QStandardPaths>
#include <QStyle>
#include <QTextBlock>
#include <QToolButton>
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

namespace {
bool isReplacedStarter(int lessonId, QString source)
{
    source.replace(QStringLiteral("\r\n"), QStringLiteral("\n"));
    const QByteArray digest = QCryptographicHash::hash(source.trimmed().toUtf8(),
                                                       QCryptographicHash::Sha256).toHex();
    // These are the unedited starter versions replaced when the lessons were shortened.
    static const std::pair<int, const char*> starters[]{
        {0, "03faf7fcf6f0739a6e7370bbf75a0c803162fb70ae123852fae63aa92420d551"},
        {0, "c16eaa5c844ae0d6ac946146bbe33405dbc9c7fdc4021e71bb03392ed07960af"},
        {1, "04b59552f8107afdc38c6574b102e74961f741c4b1d1985e3ffe0931f1501f20"},
        {1, "ba6271b863ab81b21a8bb1438d766fc40afb5faa66bd3d1a50a6ba13c08d27ee"},
        {11, "b7be07049f32d7d8c859f212d527f26c550becfa93065dab5a379ffe65e19212"},
        {11, "fd2dc587cd1a4006fdada8efc9619ba19fe37aeebfadf6032ac95cc5d6c4dcd5"},
        {13, "9fcee7e7715d333d76fa6055c6a6508315cc9f09dccbab8b3b9c83bf1470c066"},
        {13, "cc3a3a21b50a38d9844eabc166f76583be0c4ae458b54005bee77785c06dbccb"},
        {17, "584b3214b52cf37967e02fadcc5dda97e5cc48eac4718cb638d66a32639c101d"},
        {17, "b95def6aedd1206155c24da1739b8426ac872012cb6ba0737d38ef9125c09cc6"},
        {18, "12c145222858b02256c7bedf1b3e0ca2021c58159384208b1d50d1942d36f769"},
        {18, "eefd1976dd0a9839921fba56ec622cb33629d070ad67a113b2fcb8d415634c2e"},
        {19, "6df475cc6abe838312277713e2070de06bc406ca4618706be636b3dfe767e413"},
        {26, "d4080289311fecd0fe8c4e1886068f399badf409175635a928c7027b654ac8b2"},
        {27, "22da0b9b4e2c746b7a940a8283154145b1d1ca0a443c93fb387185ab0f853e8b"},
        {28, "e43153fc34cc415cde3dcfc8a1b5fd9df2c9a8098bc70bd14cca23483246abe8"},
        {29, "cfc9782dada61ef61e652559fe52d52aa6fdfa5a55ebf9dc404f6d960de9b8d6"},
        {30, "28b7a00646975ea54e7812f7c414d6d68121f4c43c6865ffeadcdcd04af63fe6"},
        {31, "7e479768765178203197315f64c25d4c533f58ca9d6139448a844aa98a3265c6"},
        {32, "06b4fd1d811a3af4f80d1c8da0979fc255d7b5caa3eb6507f51c744bdb636062"},
        {33, "35bb1137fbb3f3ba8a4cdeeb8edda6c636e8824952bf1d9acd700ca021da12c4"},
    };
    for (const auto& [id, hash] : starters) {
        if (lessonId == id && digest == hash)
            return true;
    }
    return false;
}
} // namespace

MainWindow::MainWindow(QWidget* parent) : QMainWindow(parent)
{
    setWindowTitle(QStringLiteral("C++ 数据结构与算法工作台"));
    resize(1480, 920);
    setMinimumSize(960, 610);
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
            statusLabel_->setText(QStringLiteral("启动失败，详情见运行日志"));
            showRunState(true);
            processStep_ = ProcessStep::None;
            setBusy(false);
        }
    });
    connect(&playbackTimer_, &QTimer::timeout, this, &MainWindow::stepFrame);
    loadChapter(0);
}

MainWindow::~MainWindow()
{
    process_.disconnect(this);
    if (process_.state() != QProcess::NotRunning) {
        process_.kill();
        process_.waitForFinished();
    }
}

void MainWindow::closeEvent(QCloseEvent* event)
{
    if (!saveCode()) {
        event->ignore();
        return;
    }
    QMainWindow::closeEvent(event);
}

void MainWindow::buildUi()
{
    auto* root = new QWidget(this);
    root->setObjectName(QStringLiteral("workbench"));
    auto* layout = new QVBoxLayout(root);
    layout->setContentsMargins(16, 14, 16, 12);
    layout->setSpacing(11);

    auto* navigation = new QHBoxLayout;
    navigation->setSpacing(8);
    auto* chapterLabel = new QLabel(QStringLiteral("章节"));
    auto* lessonLabel = new QLabel(QStringLiteral("小节"));
    chapterLabel->setObjectName(QStringLiteral("fieldLabel"));
    lessonLabel->setObjectName(QStringLiteral("fieldLabel"));
    chapterPicker_ = new QComboBox;
    chapterPicker_->setObjectName(QStringLiteral("chapterPicker"));
    chapterPicker_->setAccessibleName(chapterLabel->text());
    for (qsizetype index = 0; index < curriculum::chapters.size(); ++index) {
        chapterPicker_->addItem(QStringLiteral("%1 · %2").arg(index + 1)
                                    .arg(QString::fromUtf8(curriculum::chapters.at(index).title)));
    }
    lessonPicker_ = new QComboBox;
    lessonPicker_->setObjectName(QStringLiteral("lessonPicker"));
    lessonPicker_->setAccessibleName(lessonLabel->text());
    lessonPicker_->setSizeAdjustPolicy(QComboBox::AdjustToMinimumContentsLengthWithIcon);
    lessonPicker_->setMinimumContentsLength(14);
    chapterLabel->setBuddy(chapterPicker_);
    lessonLabel->setBuddy(lessonPicker_);
    previousLessonButton_ = new QPushButton(QStringLiteral("上一节"));
    nextLessonButton_ = new QPushButton(QStringLiteral("下一节"));
    runButton_ = new QPushButton(QStringLiteral("▶  运行本节"));
    runButton_->setObjectName(QStringLiteral("runExercise"));
    runButton_->setShortcut(QKeySequence(QStringLiteral("Ctrl+Return")));
    runButton_->setToolTip(QStringLiteral("保存并运行本节代码（Ctrl+Enter）"));
    navigation->addWidget(chapterLabel);
    navigation->addWidget(chapterPicker_);
    navigation->addSpacing(5);
    navigation->addWidget(lessonLabel);
    navigation->addWidget(lessonPicker_, 1);
    navigation->addWidget(previousLessonButton_);
    navigation->addWidget(nextLessonButton_);
    navigation->addSpacing(4);
    navigation->addWidget(runButton_);
    layout->addLayout(navigation);

    auto* workspace = new QSplitter(Qt::Horizontal, root);
    workspace->setChildrenCollapsible(false);
    workspace->setHandleWidth(9);
    auto* codePanel = new QWidget;
    codePanel->setMinimumWidth(315);
    codePanel->setObjectName(QStringLiteral("codePanel"));
    auto* codeLayout = new QVBoxLayout(codePanel);
    codeLayout->setContentsMargins(0, 0, 0, 0);
    codeLayout->setSpacing(0);
    auto* guide = new QWidget;
    guide->setObjectName(QStringLiteral("guide"));
    auto* guideLayout = new QVBoxLayout(guide);
    guideLayout->setContentsMargins(13, 10, 13, 10);
    guideLayout->setSpacing(5);
    lessonTitle_ = new QLabel;
    lessonTitle_->setObjectName(QStringLiteral("panelTitle"));
    lessonTitle_->setWordWrap(true);
    lessonGuide_ = new QLabel;
    lessonGuide_->setObjectName(QStringLiteral("lessonGuide"));
    lessonGuide_->setTextFormat(Qt::RichText);
    lessonGuide_->setWordWrap(true);
    lessonGuide_->setTextInteractionFlags(Qt::TextSelectableByMouse);
    guideLayout->addWidget(lessonTitle_);
    guideLayout->addWidget(lessonGuide_);
    codeLayout->addWidget(guide);

    auto* codeControls = new QHBoxLayout;
    codeControls->setContentsMargins(12, 6, 7, 6);
    valueInput_ = new QSpinBox;
    valueInput_->setRange(-999, 999);
    valueInput_->setValue(5);
    valueInput_->setAccessibleName(QStringLiteral("练习输入"));
    inputLabel_ = new QLabel(QStringLiteral("输入值"));
    inputLabel_->setObjectName(QStringLiteral("fieldLabel"));
    inputLabel_->setBuddy(valueInput_);
    resetButton_ = new QPushButton(QStringLiteral("恢复起始代码"));
    resetButton_->setToolTip(QStringLiteral("可在编辑器中按 Ctrl+Z 撤销"));
    codeControls->addWidget(inputLabel_);
    codeControls->addWidget(valueInput_);
    codeControls->addStretch();
    codeControls->addWidget(resetButton_);
    codeLayout->addLayout(codeControls);

    codeEditor_ = new CodeEditor;
    codeEditor_->setLineWrapMode(QPlainTextEdit::WidgetWidth);
    codeEditor_->setToolTip(QStringLiteral("可编辑 C++ 源码 · Ctrl+空格补全"));
    codeLayout->addWidget(codeEditor_, 1);
    workspace->addWidget(codePanel);

    auto* visualPanel = new QWidget;
    visualPanel->setMinimumWidth(430);
    visualPanel->setObjectName(QStringLiteral("visualPanel"));
    auto* visualLayout = new QVBoxLayout(visualPanel);
    visualLayout->setContentsMargins(0, 0, 0, 0);
    visualLayout->setSpacing(0);

    auto* runFlow = new QWidget;
    runFlow->setObjectName(QStringLiteral("runFlow"));
    auto* flow = new QHBoxLayout(runFlow);
    flow->setContentsMargins(12, 8, 12, 8);
    auto* visualTitle = new QLabel(QStringLiteral("运行反馈"));
    visualTitle->setObjectName(QStringLiteral("panelTitle"));
    flow->addWidget(visualTitle);
    flow->addStretch();
    auto* more = new QToolButton;
    more->setText(QStringLiteral("⋯"));
    more->setAccessibleName(QStringLiteral("回放与日志选项"));
    more->setPopupMode(QToolButton::InstantPopup);
    auto* options = new QMenu(more);
    more->setMenu(options);
    flow->addWidget(more);
    visualLayout->addWidget(runFlow);

    statusLabel_ = new QLabel;
    statusLabel_->setObjectName(QStringLiteral("statusLabel"));
    statusLabel_->setTextFormat(Qt::PlainText);
    statusLabel_->setWordWrap(true);
    statusLabel_->setTextInteractionFlags(Qt::TextSelectableByMouse);
    auto* statusRow = new QHBoxLayout;
    statusRow->addWidget(statusLabel_, 1);
    diagnostics_ = new QPushButton(QStringLiteral("查看诊断"));
    statusRow->addWidget(diagnostics_);
    visualLayout->addLayout(statusRow);
    pointerChanges_ = new QLabel;
    pointerChanges_->setObjectName(QStringLiteral("pointerChanges"));
    pointerChanges_->setStyleSheet(QStringLiteral("color: #bde0ff; background: #27374e; padding: 4px 8px;"));
    pointerChanges_->hide();
    visualLayout->addWidget(pointerChanges_);

    canvas_ = new VisualCanvas;
    canvasPage_ = new QScrollArea;
    canvasPage_->setObjectName(QStringLiteral("canvasPage"));
    canvasPage_->setFrameShape(QFrame::NoFrame);
    canvasPage_->setWidgetResizable(true);
    canvasPage_->setWidget(canvas_);
    eventLog_ = new QListWidget;
    eventLog_->setObjectName(QStringLiteral("eventLog"));
    eventLog_->setWordWrap(true);
    buildLog_ = new QPlainTextEdit;
    buildLog_->setObjectName(QStringLiteral("buildLog"));
    buildLog_->setReadOnly(true);
    buildLog_->setMaximumBlockCount(1000);
    visualLayout->addWidget(canvasPage_, 1);
    logPanel_ = workbenchPanel(this, QStringLiteral("运行日志"), buildLog_);
    auto* stepPanel = workbenchPanel(this, QStringLiteral("执行步骤"), eventLog_);
    connect(diagnostics_, &QPushButton::clicked, logPanel_, [this] { openWorkbenchPanel(logPanel_); });
    auto* logs = options->addAction(QStringLiteral("运行日志"), logPanel_,
                                    [this] { openWorkbenchPanel(logPanel_); });
    auto* frames = options->addAction(QStringLiteral("跳到执行步骤"), stepPanel,
                                      [stepPanel] { openWorkbenchPanel(stepPanel); });
    connect(options, &QMenu::aboutToShow, this, [this, logs, frames] {
        logs->setEnabled(!buildLog_->document()->isEmpty());
        frames->setEnabled(runButton_->isEnabled() && !frames_.empty());
    });
    connect(eventLog_, &QListWidget::itemActivated, stepPanel, &QDialog::hide);

    replay_ = new QWidget;
    replay_->setObjectName(QStringLiteral("replay"));
    auto* replayLayout = new QVBoxLayout(replay_);
    replayLayout->setContentsMargins(10, 8, 10, 7);
    replayLayout->setSpacing(6);
    frameCounter_ = new QLabel;
    frameCounter_->setObjectName(QStringLiteral("fieldLabel"));
    frameCounter_->setMinimumWidth(59);
    timeline_ = new QSlider(Qt::Horizontal);
    timeline_->setRange(0, 0);
    timeline_->setAccessibleName(QStringLiteral("执行时间线"));
    auto* controls = new QHBoxLayout;
    controls->setSpacing(5);
    backButton_ = new QPushButton(QStringLiteral("‹"));
    backButton_->setAccessibleName(QStringLiteral("上一步"));
    backButton_->setToolTip(backButton_->accessibleName());
    stepButton_ = new QPushButton(QStringLiteral("›"));
    stepButton_->setAccessibleName(QStringLiteral("下一步"));
    stepButton_->setToolTip(stepButton_->accessibleName());
    playButton_ = new QPushButton(QStringLiteral("播放"));
    sourceButton_ = new QPushButton(QStringLiteral("定位代码"));
    sourceButton_->setObjectName(QStringLiteral("locateTraceSource"));
    auto* speeds = options->addMenu(QStringLiteral("播放速度"));
    auto* speedGroup = new QActionGroup(speeds);
    speedGroup->setExclusive(true);
    for (const auto& [title, interval] : std::array{
             std::pair{QStringLiteral("0.5×"), 1300}, std::pair{QStringLiteral("1×"), 650},
             std::pair{QStringLiteral("2×"), 325}}) {
        auto* action = speeds->addAction(title, this, [this, interval] {
            playbackTimer_.setInterval(interval);
        });
        action->setCheckable(true);
        action->setChecked(interval == 650);
        speedGroup->addAction(action);
    }
    playbackTimer_.setInterval(650);
    controls->addWidget(backButton_);
    controls->addWidget(stepButton_);
    controls->addWidget(playButton_);
    controls->addWidget(timeline_, 1);
    controls->addWidget(frameCounter_);
    controls->addWidget(sourceButton_);
    replayLayout->addLayout(controls);
    visualLayout->addWidget(replay_);
    workspace->addWidget(visualPanel);
    workspace->setSizes({515, 890});
    layout->addWidget(workspace, 1);
    setCentralWidget(root);

    setStyleSheet(QStringLiteral(R"css(
        #workbench { background: #181b25; }
        #codePanel, #visualPanel { background: #242937; border: 1px solid #353e51; }
        #guide { background: #27374a; border-bottom: 1px solid #42617d; }
        #panelTitle { color: #f1f5ff; font-size: 15pt; font-weight: 600; }
        #lessonGuide { color: #deebf9; }
        #fieldLabel { color: #a7c9ec; }
        #statusLabel {
            background: #273349; color: #e1edff; border-top: 1px solid #3c4b62;
            padding: 6px 12px;
        }
        #statusLabel[failed="true"] { color: #ffbea8; background: #392e37; }
        QComboBox, QSpinBox, QPushButton {
            background: #2a3244; color: #edf4ff; border: 1px solid #4a5873;
            border-radius: 4px; padding: 4px 8px; min-height: 19px;
        }
        QComboBox { padding-right: 19px; }
        QComboBox QAbstractItemView {
            background: #252c3d; color: #edf4ff; selection-background-color: #395779;
            selection-color: white; outline: none;
        }
        QPushButton:hover:enabled { background: #35425a; border-color: #8abaff; }
        QPushButton:disabled, QComboBox:disabled { color: #adb9cc; background: #232936; }
        QPushButton#runExercise:enabled { background: #1e4d43; border-color: #56a88a; color: #d9fff0; }
        QPushButton#runExercise:hover:enabled { background: #285e51; }
        QPlainTextEdit#codeEditor, QPlainTextEdit#buildLog, QListWidget#eventLog {
            background: #1c202b; color: #e8effb; border: 1px solid #343d50;
            selection-background-color: #345677;
        }
        #buildLog { font-family: "Consolas"; }
        #eventLog::item { padding: 5px 8px; }
        #canvasPage { background: #1c2330; border: 1px solid #354159; }
        QToolButton { background: #2a3244; color: #edf4ff; border: 1px solid #4a5873; padding: 3px 7px; }
        QMenu { background: #252c3d; color: #edf4ff; selection-background-color: #395779; }
        #replay { background: #222a3a; border-top: 1px solid #39465e; }
        QSlider::groove:horizontal { background: #44536e; height: 4px; }
        QSlider::sub-page:horizontal { background: #86bff5; }
        QSlider::handle:horizontal { background: #b4d8ff; width: 12px; margin: -4px 0; border-radius: 6px; }
        QScrollBar { background: #232937; }
        QScrollBar:vertical { width: 10px; }
        QScrollBar:horizontal { height: 10px; }
        QScrollBar::handle { background: #586b89; border-radius: 3px; }
        QScrollBar::handle:vertical { min-height: 24px; }
        QScrollBar::handle:horizontal { min-width: 24px; }
        QScrollBar::add-line, QScrollBar::sub-line { width: 0; height: 0; }
        QSplitter::handle:hover { background: #526c8c; }
    )css"));

    connect(chapterPicker_, &QComboBox::currentIndexChanged, this, [this](int index) {
        loadChapter(index);
    });
    connect(lessonPicker_, &QComboBox::currentIndexChanged, this, [this] { loadExampleCode(); });
    connect(codeEditor_, &QPlainTextEdit::textChanged, this, [this] { setBusy(!runButton_->isEnabled()); });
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
        cursor.movePosition(QTextCursor::Start);
        codeEditor_->setTextCursor(cursor);
        resetView();
    });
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
    if (chapterIndex < 0)
        return;
    if (!saveCode()) {
        const QSignalBlocker blockChapterSignals(chapterPicker_);
        chapterPicker_->setCurrentIndex(loadedChapter_);
        return;
    }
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
    const bool usesInput = !codeEditor_->document()
        ->find(QStringLiteral("@NODE_VALUE@"), 0, QTextDocument::FindCaseSensitively).isNull();
    inputLabel_->setVisible(usesInput);
    valueInput_->setVisible(usesInput);
    valueInput_->setEnabled(!busy);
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
    const int chapterIndex = chapterPicker_->currentIndex();
    const int lessonIndex = lessonPicker_->currentIndex();
    if (chapterIndex < 0 || lessonIndex < 0)
        return;
    if (!saveCode()) {
        const QSignalBlocker blockLessonSignals(lessonPicker_);
        lessonPicker_->setCurrentIndex(loadedLesson_);
        return;
    }

    const auto& lesson = curriculum::chapters.at(chapterIndex).lessons.at(lessonIndex);
    loadedChapter_ = chapterIndex;
    loadedLesson_ = lessonIndex;
    loadedLessonId_ = lesson.id();
    lessonTitle_->setText(QString::fromUtf8(lesson.title));
    lessonGuide_->setText(QStringLiteral(
        "<span style='color:#a7d1ff'>目标</span>　%1<br>"
        "<span style='color:#f2d292'>动手</span>　%2<br>"
        "<span style='color:#a5e4c8'>观察</span>　%3")
        .arg(QString::fromUtf8(lesson.goal).toHtmlEscaped(),
             QString::fromUtf8(lesson.exercise).toHtmlEscaped(),
             QString::fromUtf8(lesson.observation).toHtmlEscaped()));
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
        if (!matchesOlderStarter && !matchesLegacyStarter
            && !isReplacedStarter(loadedLessonId_, savedCode))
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

bool MainWindow::saveCode()
{
    if (loadedLessonId_ < 0 || !codeEditor_->document()->isModified())
        return true;
    const QString path = codePath(loadedLessonId_);
    if (!writeTextFile(path, codeEditor_->toPlainText())) {
        statusLabel_->setText(QStringLiteral("无法保存草稿：%1").arg(path));
        return false;
    }
    codeEditor_->document()->setModified(false);
    return true;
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
    if (process_.state() != QProcess::NotRunning || !saveCode())
        return;
    resetView();
    if (!prepareRunner()) {
        appendLog(QStringLiteral("无法生成临时运行工程。"));
        statusLabel_->setText(QStringLiteral("无法生成运行工程"));
        showRunState(true);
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
    appendLog(QStringLiteral("CMake 配置中…"));
    startProcess(ProcessStep::Configure, arguments);
}

void MainWindow::startProcess(ProcessStep step, const QStringList& arguments)
{
    processStep_ = step;
    showRunState(false);
    const std::array labels{QStringLiteral("待运行"), QStringLiteral("配置运行工程…"),
                            QStringLiteral("编译本节代码…"), QStringLiteral("执行并记录快照…")};
    statusLabel_->setText(labels[static_cast<int>(step)]);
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
        return;
    }
    const QJsonObject frame = document.object();
    frames_.push_back(frame);
    eventLog_->addItem(QStringLiteral("%1  %2")
        .arg(eventLog_->count() + 1, 3, 10, QLatin1Char('0'))
        .arg(frame.value(QStringLiteral("message")).toString()));
    timeline_->setRange(0, static_cast<int>(frames_.size()) - 1);
    showFrame(static_cast<int>(frames_.size()) - 1);
}

void MainWindow::handleProcessFinished(int exitCode, QProcess::ExitStatus status)
{
    handleOutput(process_.readAllStandardOutput(), false);
    handleOutput(process_.readAllStandardError(), true);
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
        startProcess(ProcessStep::Execute, {});
        return;
    }
    if (pendingOutput_.startsWith("TRACE "))
        parseTraceLine(pendingOutput_.trimmed().mid(6));
    else if (!pendingOutput_.trimmed().isEmpty())
        appendLog(QString::fromUtf8(pendingOutput_).trimmed());
    pendingOutput_.clear();
    if (processStep_ == ProcessStep::Execute && status == QProcess::NormalExit && exitCode == 0) {
        appendLog(QStringLiteral("算法执行完成。可用单步或播放回看全部帧。"));
        showRunState(false);
        if (frames_.empty())
            statusLabel_->setText(QStringLiteral("执行完成。调用 trace:: 函数可将步骤发送到画布。"));
        else
            showFrame(0);
    } else {
        appendLog(QStringLiteral("运行失败，退出码 %1。请查看构建与运行日志。")
            .arg(exitCode));
        const QString phase = processStep_ == ProcessStep::Configure ? QStringLiteral("配置")
            : processStep_ == ProcessStep::Build ? QStringLiteral("编译") : QStringLiteral("运行");
        statusLabel_->setText(QStringLiteral("%1失败 · 退出码 %2").arg(phase).arg(exitCode));
        showRunState(true);
    }
    processStep_ = ProcessStep::None;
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
    const auto kind = visualFrame.value(QStringLiteral("kind")).toString();
    const bool pointers = kind == QStringLiteral("list") || kind == QStringLiteral("pointerTree");
    pointerChanges_->setVisible(pointers);
    if (pointers) {
        QHash<QString, QJsonObject> previousNodes;
        for (int previous = index - 1; previous >= 0; --previous) {
            const auto& candidate = frames_.at(static_cast<std::size_t>(previous));
            if (candidate.value(QStringLiteral("kind")) != kind)
                continue;
            for (const auto& item : candidate.value(QStringLiteral("nodes")).toArray()) {
                const auto node = item.toObject();
                previousNodes.insert(node.value(QStringLiteral("address")).toString(), node);
            }
            break;
        }
        const auto nodes = visualFrame.value(QStringLiteral("nodes")).toArray();
        int added = 0, changed = 0;
        const QStringList links = kind == QStringLiteral("list") ? QStringList{QStringLiteral("next")}
            : QStringList{QStringLiteral("left"), QStringLiteral("right")};
        for (const auto& item : nodes) {
            const auto node = item.toObject();
            const auto before = previousNodes.take(node.value(QStringLiteral("address")).toString());
            added += before.isEmpty();
            if (!before.isEmpty()) {
                for (const auto& link : links)
                    changed += before.value(link) != node.value(link);
            }
        }
        pointerChanges_->setText(QStringLiteral("可达节点 %1　·　新增 %2　·　移出 %3　·　改接 %4")
                                     .arg(nodes.size()).arg(added).arg(previousNodes.size()).arg(changed));
    }
    if (const auto target = canvas_->focusedPointer())
        canvasPage_->ensureVisible(target->x(), target->y(), 88, 70);
    sourceLine_ = frame.value(QStringLiteral("line")).toInt();
    statusLabel_->setText(frame.value(QStringLiteral("message")).toString());
    frameCounter_->setText(QStringLiteral("%1 / %2 步").arg(index + 1).arg(frames_.size()));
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
    timeline_->setEnabled(!busy && frames_.size() > 1);
    replay_->setVisible(!frames_.empty() && !busy);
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
    logPanel_->hide();
    canvas_->clear();
    pointerChanges_->hide();
    const QSignalBlocker timelineBlocker(timeline_);
    timeline_->setRange(0, 0);
    timeline_->setValue(0);
    timeline_->setEnabled(false);
    frameCounter_->setText(QStringLiteral("0 / 0 步"));
    statusLabel_->setText(QStringLiteral("待运行"));
    showRunState(false);
    setBusy(false);
}

void MainWindow::showRunState(bool failed)
{
    statusLabel_->setProperty("failed", failed);
    diagnostics_->setVisible(failed);
    statusLabel_->style()->unpolish(statusLabel_);
    statusLabel_->style()->polish(statusLabel_);
}
