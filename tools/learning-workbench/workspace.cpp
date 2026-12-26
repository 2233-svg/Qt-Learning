#include "workspace.hpp"
#include "code_editor.hpp"
#include "concurrency_view.hpp"
#include "course_evidence.hpp"
#include "io_process_view.hpp"
#include "visual_canvas.hpp"
#include "widget_preview.hpp"
#include "../../common/qt_msvc_environment.hpp"

#include "../../common/qt_workbench_panel.hpp"

#include <QComboBox>
#include <QCryptographicHash>
#include <QDesktopServices>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QJsonArray>
#include <QJsonDocument>
#include <QKeySequence>
#include <QLabel>
#include <QLineEdit>
#include <QMenu>
#include <QMessageBox>
#include <QSaveFile>
#include <QScrollArea>
#include <QSignalBlocker>
#include <QSpinBox>
#include <QSplitter>
#include <QStackedWidget>
#include <QStandardPaths>
#include <QStringDecoder>
#include <QTextBlock>
#include <QToolButton>
#include <QUrl>
#include <algorithm>
#include <ranges>
#ifdef Q_OS_WIN
#include <qt_windows.h>
#endif

namespace {
constexpr qsizetype frameLimit = 2000;
constexpr qsizetype lineLimit = 1024 * 1024;

bool writeText(const QString& path, const QString& text)
{
    if (!QDir().mkpath(QFileInfo(path).absolutePath()))
        return false;
    QSaveFile file(path);
    const auto bytes = text.toUtf8();
    return file.open(QIODevice::WriteOnly) && file.write(bytes) == bytes.size() && file.commit();
}

QDir practiceData(const QString& courseId)
{
    return QDir(QDir(QStandardPaths::writableLocation(QStandardPaths::AppDataLocation))
                    .filePath(QStringLiteral("exercises/") + courseId));
}

QString decodeLog(const QByteArray& bytes)
{
    QStringDecoder decoder(QStringDecoder::Utf8);
    const QString utf8 = decoder(bytes);
    return decoder.hasError() ? QString::fromLocal8Bit(bytes) : utf8;
}
} // namespace

Workspace::Workspace(const QString& courseId, QWidget* parent) : QMainWindow(parent)
{
    QString error;
    const auto courses = loadCourses(&error, courseId);
    if (!courses.isEmpty())
        course_ = courses.first();
    setWindowTitle(course_.title);
    const bool testCourse = course_.id == "gtest";
    const bool fileCourse = course_.id == "io";
    const bool concurrencyCourse = course_.id == "concurrency";
    playbackUseful_ = course_.showPlayback && !testCourse;
    resize(1280, 800);
    setMinimumSize(920, 610);

    auto* root = new QWidget;
    auto* layout = new QVBoxLayout(root);
    layout->setContentsMargins(12, 10, 12, 10);
    layout->setSpacing(8);
    auto* toolbar = new QHBoxLayout;
    auto* chapterLabel = new QLabel(QStringLiteral("章节"));
    auto* lessonLabel = new QLabel(QStringLiteral("小节"));
    chapters_ = new QComboBox;
    chapters_->setObjectName(QStringLiteral("chapterPicker"));
    chapters_->setAccessibleName(chapterLabel->text());
    chapters_->setSizeAdjustPolicy(QComboBox::AdjustToMinimumContentsLengthWithIcon);
    chapters_->setMinimumContentsLength(13);
    chapterLabel->setBuddy(chapters_);
    lessons_ = new QComboBox;
    lessons_->setObjectName(QStringLiteral("lessonPicker"));
    lessons_->setAccessibleName(lessonLabel->text());
    lessons_->setSizeAdjustPolicy(QComboBox::AdjustToMinimumContentsLengthWithIcon);
    lessons_->setMinimumContentsLength(14);
    lessonLabel->setBuddy(lessons_);
    previous_ = new QPushButton(QStringLiteral("上一节"));
    next_ = new QPushButton(QStringLiteral("下一节"));
    project_ = new QPushButton(QStringLiteral("项目实作"));
    project_->setObjectName(QStringLiteral("openProjectLessons"));
    const auto isProjectLesson = [](const LessonEntry& lesson) {
        return !lesson.outcomes.isEmpty() || lesson.nativeGraphics || lesson.section.startsWith(QStringLiteral("项目实作"));
    };
    const auto projectEntry = std::ranges::find_if(course_.lessons, isProjectLesson);
    project_->setVisible(projectEntry != course_.lessons.end());
    const auto projectIndex = static_cast<int>(projectEntry - course_.lessons.begin());
    connect(project_, &QPushButton::clicked, this, [this, projectIndex] { select(projectIndex); });
    run_ = new QPushButton(testCourse ? QStringLiteral("运行测试") : QStringLiteral("运行本节"));
    run_->setObjectName(QStringLiteral("runLesson"));
    run_->setShortcut(QKeySequence(QStringLiteral("Ctrl+Return")));
    run_->setToolTip(QStringLiteral("运行当前源码（Ctrl+Enter）"));
    stop_ = new QPushButton(QStringLiteral("停止"));
    stop_->setObjectName(QStringLiteral("stopLesson"));
    auto* more = new QToolButton;
    more->setText(QStringLiteral("⋯"));
    more->setObjectName(QStringLiteral("lessonOptions"));
    more->setAccessibleName(QStringLiteral("本节选项"));
    more->setToolTip(QStringLiteral("本节选项"));
    more->setPopupMode(QToolButton::InstantPopup);
    options_ = new QMenu(more);
    more->setMenu(options_);
    toolbar->addWidget(chapterLabel);
    toolbar->addWidget(chapters_);
    toolbar->addWidget(lessonLabel);
    toolbar->addWidget(lessons_, 1);
    toolbar->addWidget(previous_);
    toolbar->addWidget(next_);
    toolbar->addWidget(project_);
    toolbar->addWidget(run_);
    toolbar->addWidget(stop_);
    toolbar->addWidget(more);
    layout->addLayout(toolbar);

    auto* split = new QSplitter;
    split->setHandleWidth(9);
    split->setChildrenCollapsible(false);
    auto* source = new QWidget;
    source->setMinimumWidth(330);
    auto* sourceLayout = new QVBoxLayout(source);
    sourceLayout->setContentsMargins(0, 0, 0, 0);
    heading_ = new QLabel;
    heading_->setTextFormat(Qt::PlainText);
    heading_->setObjectName(QStringLiteral("lessonTitle"));
    heading_->setWordWrap(true);
    guide_ = new QLabel;
    guide_->setObjectName(QStringLiteral("lessonGuide"));
    guide_->setWordWrap(true);
    guide_->setTextFormat(Qt::RichText);
    guide_->setTextInteractionFlags(Qt::TextSelectableByMouse);
    sourceLayout->addWidget(heading_);
    sourceLayout->addWidget(guide_);
    sourcePicker_ = new QComboBox;
    sourcePicker_->setObjectName(QStringLiteral("projectFilePicker"));
    sourcePicker_->setAccessibleName(QStringLiteral("本节源码文件"));
    sourcePicker_->setSizeAdjustPolicy(QComboBox::AdjustToMinimumContentsLengthWithIcon);
    sourcePicker_->setMinimumContentsLength(22);
    sourceLayout->addWidget(sourcePicker_);
    connect(sourcePicker_, &QComboBox::activated, this, &Workspace::openSource);

    input_ = new QSpinBox;
    input_->setRange(-999, 999);
    input_->setAccessibleName(QStringLiteral("练习输入值"));
    sourceLayout->addWidget(input_, 0, Qt::AlignLeft);
    editor_ = new CodeEditor;
    editor_->setLineWrapMode(QPlainTextEdit::WidgetWidth);
    editor_->setToolTip(QStringLiteral("Ctrl+空格打开补全"));
    sourceLayout->addWidget(editor_, 1);
    if (fileCourse) {
        auto* inputPanel = new QWidget;
        auto* inputs = new QVBoxLayout(inputPanel);
        inputs->setContentsMargins(0, 0, 0, 0);
        fileArguments_ = new QLineEdit;
        fileArguments_->setObjectName(QStringLiteral("fileArguments"));
        fileArguments_->setPlaceholderText(QStringLiteral("运行参数，含空格时用双引号"));
        fileInput_ = new QPlainTextEdit;
        fileInput_->setObjectName(QStringLiteral("fileInput"));
        fileInput_->setPlaceholderText(QStringLiteral("标准输入"));
        fileInput_->setMaximumHeight(62);
        inputs->addWidget(fileArguments_);
        inputs->addWidget(fileInput_);
        auto* toggle = new QPushButton(QStringLiteral("输入与参数"));
        toggle->setObjectName(QStringLiteral("ioInputOptions"));
        toggle->setCheckable(true);
        sourceLayout->addWidget(toggle, 0, Qt::AlignLeft);
        sourceLayout->addWidget(inputPanel);
        inputPanel->hide();
        connect(toggle, &QPushButton::toggled, inputPanel, &QWidget::setVisible);
    }
    split->addWidget(source);

    auto* feedback = new QWidget;
    feedback->setMinimumWidth(345);
    auto* display = new QVBoxLayout(feedback);
    display->setContentsMargins(0, 0, 0, 0);
    auto* summary = new QHBoxLayout;
    if (!course_.feedbackTitle.isEmpty()) {
        auto* title = new QLabel(course_.feedbackTitle);
        title->setObjectName(QStringLiteral("feedbackTitle"));
        summary->addWidget(title);
    }
    status_ = new QLabel;
    status_->setTextFormat(Qt::PlainText);
    status_->setWordWrap(true);
    status_->setObjectName(QStringLiteral("runStatus"));
    summary->addWidget(status_, 1);
    logLink_ = new QPushButton(QStringLiteral("查看诊断"));
    logLink_->setObjectName(QStringLiteral("runDiagnostic"));
    summary->addWidget(logLink_);
    display->addLayout(summary);

    log_ = new QPlainTextEdit;
    log_->setObjectName(QStringLiteral("runLog"));
    log_->setReadOnly(true);
    log_->setMaximumBlockCount(1000);
    logPanel_ = workbenchPanel(this, QStringLiteral("运行日志"), log_);
    connect(logLink_, &QPushButton::clicked, logPanel_, [this] { openWorkbenchPanel(logPanel_); });

    if (testCourse) {
        testResults_ = new GtestResults([this](int line) { locateSource(line); });
        display->addWidget(testResults_, 1);
    } else {
        evidence_ = CourseEvidence::create(course_.id);
        if (evidence_)
            display->addWidget(evidence_);
        output_ = new QStackedWidget;
        if (concurrencyCourse) {
            concurrency_ = new ConcurrencyView([this](int index) {
                if (stage_ == Stage::Idle)
                    framePicker_->setCurrentIndex(index);
            });
            output_->addWidget(concurrency_);
        } else {
            frameTitle_ = new QLabel;
            frameTitle_->setWordWrap(true);
            frameTitle_->setTextFormat(Qt::PlainText);
            frameTitle_->setObjectName(QStringLiteral("frameTitle"));
            display->addWidget(frameTitle_);
            cards_ = new IoCards;
            cards_->setObjectName(fileCourse ? QStringLiteral("ioSteps") : QStringLiteral("observationCards"));
            if (fileCourse) {
                ioProcess_ = new IoProcessView([this](int index) {
                    if (stage_ == Stage::Idle)
                        framePicker_->setCurrentIndex(index);
                });
                cards_->prepend(ioProcess_);
            }
            output_->addWidget(cards_);
            canvas_ = new VisualCanvas;
            auto* canvasPage = new QScrollArea;
            canvasPage->setWidgetResizable(true);
            canvasPage->setFrameShape(QFrame::NoFrame);
            canvasPage->setWidget(canvas_);
            output_->addWidget(canvasPage);
            picture_ = new WidgetPreview;
            output_->addWidget(picture_);
        }
        replay_ = new QWidget;
        auto* replayLayout = new QHBoxLayout(replay_);
        replayLayout->setContentsMargins(0, 0, 0, 0);
        framePicker_ = new QComboBox;
        framePicker_->setObjectName(QStringLiteral("framePicker"));
        framePicker_->setAccessibleName(QStringLiteral("运行步骤"));
        framePicker_->setSizeAdjustPolicy(QComboBox::AdjustToMinimumContentsLengthWithIcon);
        framePicker_->setMinimumContentsLength(15);
        replayLayout->addWidget(framePicker_, 1);
        play_ = new QPushButton(QStringLiteral("播放"));
        play_->setVisible(playbackUseful_);
        replayLayout->addWidget(play_);
        sourceLine_ = new QPushButton(QStringLiteral("定位代码"));
        sourceLine_->setObjectName(QStringLiteral("frameSource"));
        replayLayout->addWidget(sourceLine_);
        if (concurrencyCourse || fileCourse)
            replayLayout->insertStretch(0, 1);
        if (playbackUseful_ && !concurrencyCourse && !fileCourse)
            display->addWidget(replay_);
        display->addWidget(output_, 1);
        if (!playbackUseful_ || concurrencyCourse || fileCourse)
            display->addWidget(replay_);
    }
    split->addWidget(feedback);
    split->setSizes({course_.editorShare * 12, (100 - course_.editorShare) * 12});
    layout->addWidget(split, 1);
    setCentralWidget(root);

    setStyleSheet(QStringLiteral(R"css(
        QMainWindow, QWidget { background: #20242b; color: #edf3fc; font-family: "Segoe UI", "Microsoft YaHei UI"; }
        #lessonTitle { color: #a2dcff; font-size: 18px; font-weight: bold; padding: 2px 0; }
        #lessonGuide, #runStatus {
            background: #263142; border: 1px solid #3b506e; border-radius: 4px; padding: 8px;
        }
        #runStatus { color: #b7dcff; }
        #feedbackTitle { color: #c7dbef; font-weight: 600; padding: 0 3px; }
        #frameTitle { color: #e6c78e; padding-left: 3px; }
        QPlainTextEdit { background: #181d25; border: 1px solid #425166; selection-background-color: #405d88; }
        QPlainTextEdit#codeEditor, QPlainTextEdit#runLog, #ioFilePreview {
            font-family: "Cascadia Mono", "Consolas"; font-size: 10pt;
        }
        QComboBox, QPushButton, QToolButton, QSpinBox, QLineEdit {
            background: #2b3545; border: 1px solid #546984; border-radius: 4px; padding: 5px 8px;
        }
        QComboBox QAbstractItemView, QMenu { background: #242f40; color: #f1f6ff; selection-background-color: #315b80; }
        QMenu::item { padding: 5px 16px; }
        QMenu::item:selected { background: #315b80; }
        QPushButton:disabled, QComboBox:disabled { color: #a7b3c5; }
        QPushButton:hover:enabled, QToolButton:hover { background: #354965; }
        QPushButton#runLesson:enabled { background: #215d65; color: #f0ffff; border-color: #4b9699; }
        #runDiagnostic { color: #ffcab7; border-color: #9d6764; }
        QSplitter::handle:hover { background: #526c8c; }
        #ioCards, #gtestResults, #gtestCards { background: #1b222e; }
        #ioStepCard, #ioFileCard, #gtestCase {
            background: #252f3f; border: 1px solid #42516a;
            border-left: 3px solid #759ac9; border-radius: 5px;
        }
        #ioStepCard[state="changed"], #ioFileCard[state="changed"] { border-left-color: #f1cb87; }
        #ioStepCard[state="failed"], #gtestCase[outcome="failed"] { border-left-color: #f1a191; }
        #ioFileCard[state="added"], #gtestCase[outcome="passed"] { border-left-color: #87d9ae; }
        #ioFileCard[state="removed"] { border-left-color: #8996ae; }
        #gtestCase[outcome="skipped"] { border-left-color: #ebcb83; }
        #ioHeading, #ioFilePath, #ioFileHeading, #gtestName, #gtestObservationTitle {
            color: #edf5ff; background: transparent; font-weight: 600;
        }
        #ioPrevious, #ioFileSize, #ioMeta, #gtestParameter, #gtestMeta {
            color: #bdcce4; background: transparent;
        }
        #ioValue, #gtestValue { color: #ddedff; background: transparent; }
        #ioStepCard[state="changed"] #ioValue, #ioFileCard[state="changed"] #ioFileSize, #gtestChanged {
            color: #f7d799; background: transparent;
        }
        #ioFileCard[state="added"] #ioFileSize { color: #a5e6c0; }
        #ioInputOptions:checked, #ioHex:checked { background: #2e4b68; color: #eaf5ff; }
        #gtestBadge { background: #294c42; color: #b9efd2; border-radius: 4px; padding: 3px 7px; }
        #gtestCase[outcome="failed"] #gtestBadge { background: #543a42; color: #ffcbc1; }
        #gtestCase[outcome="skipped"] #gtestBadge { background: #4b4235; color: #f7dfaa; }
        #gtestSegment { background: #80cdb0; border-radius: 2px; }
        #gtestSegment[outcome="failed"] { background: #f2a397; }
        #gtestSegment[outcome="skipped"] { background: #ebcb83; }
        #gtestDiagnostic {
            background: #302733; color: #ffcec4; border: 1px solid #67444d;
            border-radius: 4px; padding: 7px 9px;
        }
        #gtestCase[outcome="skipped"] #gtestDiagnostic {
            background: #373129; color: #f7dfaa; border-color: #655540;
        }
        #gtestObservation { background: #202939; border: 1px solid #40516c; border-radius: 4px; }
        QScrollBar:vertical { background: #222b3b; width: 10px; }
        QScrollBar::handle:vertical { background: #536987; min-height: 23px; border-radius: 3px; }
        QScrollBar::add-line:vertical, QScrollBar::sub-line:vertical { height: 0; }
        QScrollBar::add-page:vertical, QScrollBar::sub-page:vertical { background: transparent; }
    )css"));

#ifdef Q_OS_WIN
    process_.setCreateProcessArgumentsModifier([](QProcess::CreateProcessArguments* args) {
        args->flags |= CREATE_NO_WINDOW;
    });
#endif
    connect(chapters_, &QComboBox::activated, this, [this](int index) {
        select(chapters_->itemData(index).toInt());
    });
    connect(lessons_, &QComboBox::activated, this, [this](int index) {
        select(lessons_->itemData(index).toInt());
    });
    connect(options_, &QMenu::aboutToShow, this, &Workspace::updateOptions);
    connect(previous_, &QPushButton::clicked, this, [this] { moveLesson(-1); });
    connect(next_, &QPushButton::clicked, this, [this] { moveLesson(1); });
    connect(run_, &QPushButton::clicked, this, &Workspace::startRun);
    connect(stop_, &QPushButton::clicked, this, [this] {
        cancellation_ = QStringLiteral("本次运行已停止。");
        process_.kill();
    });
    connect(editor_, &QPlainTextEdit::textChanged, this, &Workspace::updateControls);
    if (concurrency_) {
        connect(&process_, &QProcess::started, this, [this] {
            if (stage_ == Stage::Run)
                concurrency_->start(process_.processId());
        });
    }
    connect(&process_, &QProcess::readyReadStandardOutput, this, [this] { readOutput(); });
    connect(&process_, &QProcess::readyReadStandardError, this, [this] {
        log_->appendPlainText(decodeLog(process_.readAllStandardError()).trimmed());
    });
    connect(&process_, qOverload<int, QProcess::ExitStatus>(&QProcess::finished),
            this, &Workspace::finishProcess);
    connect(&process_, &QProcess::errorOccurred, this, [this](QProcess::ProcessError error) {
        if (error == QProcess::FailedToStart) {
            if (evidence_)
                evidence_->finishPhase(phaseClock_.elapsed(), false);
            finishRun(process_.errorString(), false);
        }
    });
    timeout_.setSingleShot(true);
    connect(&timeout_, &QTimer::timeout, this, [this] {
        cancellation_ = QStringLiteral("当前步骤超时，已停止。");
        process_.kill();
    });

    if (framePicker_) {
        const auto pause = [this] {
            playback_.stop();
            play_->setText(QStringLiteral("播放"));
        };
        connect(framePicker_, &QComboBox::currentIndexChanged, this, [this, pause](int index) {
            pause();
            showFrame(index);
        });
        connect(sourceLine_, &QPushButton::clicked, this, [this, pause] {
            pause();
            locateSource(frameLine_);
        });
        connect(play_, &QPushButton::clicked, this, [this, pause] {
            if (playback_.isActive()) {
                pause();
                return;
            }
            const int next = framePicker_->currentIndex() + 1;
            const bool showingFinalPicture = lesson_ && (!lesson_->outcomes.isEmpty() || lesson_->nativeGraphics)
                && output_->currentWidget() == picture_
                && std::none_of(frames_.cbegin() + qMax(0, next), frames_.cend(),
                    [](const QJsonObject& frame) { return frame.value("kind").toString() == "picture"; });
            if (next >= frames_.size() || showingFinalPicture)
                showFrame(0);
            play_->setText(QStringLiteral("暂停"));
            playback_.start(550);
        });
        connect(&playback_, &QTimer::timeout, this, [this, pause] {
            const int next = framePicker_->currentIndex() + 1;
            if (next < frames_.size())
                showFrame(next);
            else
                pause();
        });
    }

    addNavigation();
    if (chapters_->count() == 0) {
        status_->setText(error.isEmpty() ? QStringLiteral("找不到可运行的小节") : error);
        updateControls();
        return;
    }
    int start = chapters_->itemData(0).toInt();
    QFile progress(practiceData(course_.id).filePath("last-lesson.txt"));
    if (progress.open(QIODevice::ReadOnly)) {
        const auto previous = QString::fromUtf8(progress.readAll()).trimmed();
        for (qsizetype index = 0; index < course_.lessons.size(); ++index) {
            const auto& lesson = course_.lessons.at(index);
            if (!previous.isEmpty() && (lesson.id == previous || lesson.priorDraftId == previous)) {
                if (!lesson.projectTask && lesson.runnable) {
                    start = static_cast<int>(index);
                } else if (lesson.projectTask) {
                    for (qsizetype anchor = 0; anchor < course_.lessons.size(); ++anchor) {
                        const auto& targets = course_.lessons.at(anchor).practiceTargets;
                        if (std::ranges::any_of(targets, [&lesson](const auto& target) {
                                return target.matches(lesson);
                            })) {
                            start = static_cast<int>(anchor);
                            break;
                        }
                    }
                    projectAnchor_ = start;
                    start = static_cast<int>(index);
                }
                break;
            }
        }
    }
    select(start);
}

Workspace::~Workspace()
{
    saveDraft();
    if (lesson_)
        writeText(practiceData(course_.id).filePath("last-lesson.txt"), lesson_->id);
    process_.disconnect(this);
    if (process_.state() != QProcess::NotRunning) {
        process_.kill();
        process_.waitForFinished(3000);
    }
}

void Workspace::addNavigation()
{
    QString section;
    for (qsizetype index = 0; index < course_.lessons.size(); ++index) {
        const auto& lesson = course_.lessons.at(index);
        if (lesson.runnable && !lesson.projectTask && (chapters_->count() == 0 || section != lesson.section)) {
            section = lesson.section;
            chapters_->addItem(section, index);
        }
    }
}

int Workspace::chapterAnchor() const
{
    return lesson_ && lesson_->projectTask ? projectAnchor_ : current_;
}

void Workspace::syncChapterPickers()
{
    const int anchor = chapterAnchor();
    if (anchor < 0 || chapters_->count() == 0)
        return;
    const QSignalBlocker chapterSignal(chapters_);
    const QSignalBlocker lessonSignal(lessons_);
    int chapter = 0;
    while (chapter + 1 < chapters_->count() && chapters_->itemData(chapter + 1).toInt() <= anchor)
        ++chapter;
    chapters_->setCurrentIndex(chapter);
    lessons_->clear();
    const auto section = course_.lessons.at(anchor).section;
    for (int index = chapters_->itemData(chapter).toInt(); index < course_.lessons.size(); ++index) {
        const auto& lesson = course_.lessons.at(index);
        if (!lesson.runnable || lesson.projectTask || lesson.section != section)
            continue;
        lessons_->addItem(QStringLiteral("%1. %2").arg(lessons_->count() + 1).arg(lesson.title), index);
    }
    lessons_->setCurrentIndex(lessons_->findData(anchor));
}

void Workspace::select(int index)
{
    if (index < 0 || index >= course_.lessons.size() || stage_ != Stage::Idle || index == current_)
        return;
    if (!saveDraft()) {
        syncChapterPickers();
        return;
    }

    const auto& target = course_.lessons.at(index);
    if (!target.runnable)
        return;
    if (target.projectTask && projectAnchor_ < 0)
        projectAnchor_ = current_;
    if (!target.projectTask)
        projectAnchor_ = -1;
    current_ = index;
    lesson_ = &target;
    priorTestReport_.reset();
    priorIoFiles_.reset();
    syncChapterPickers();
    heading_->setText(lesson_->projectTask
        ? QStringLiteral("项目示例 · %1").arg(QFileInfo(lesson_->source).fileName())
        : lesson_->title);
    input_->setValue(lesson_->inputDefault);
    const auto label = lesson_->inputLabel.isEmpty() ? QStringLiteral("输入") : lesson_->inputLabel;
    input_->setPrefix(label + QLatin1Char(' '));
    input_->setAccessibleName(label);
    if (fileInput_) {
        fileInput_->clear();
        fileArguments_->clear();
    }
    resetTrace();
    currentSource_.clear();
    sourcePicker_->clear();
    sourcePicker_->addItem(QStringLiteral("练习入口 · %1").arg(QFileInfo(lesson_->source).fileName()), lesson_->source);
    for (const auto& source : lesson_->editableSources) {
        const QFileInfo info(source);
        sourcePicker_->addItem(info.dir().dirName() + "/" + info.fileName(), source);
    }
    sourcePicker_->setVisible(!lesson_->editableSources.isEmpty());
    const bool guided = !lesson_->projectTask;
    editor_->setTraceCompletionsEnabled(guided);
    editor_->addCompletionNamespace(QStringLiteral("lesson"), guided
        ? QStringList{"step", "check", "projectCheck", "number", "yes", "diagram", "plot", "widget"} : QStringList{});
    editor_->addCompletionNamespace(QStringLiteral("testing"), lesson_->googleTest
        ? QStringList{"Test", "TestWithParam", "Values", "ValuesIn", "InitGoogleTest"} : QStringList{});
    editor_->setExtraCompletionWords(lesson_->googleTest ? QStringList{
        "TEST", "TEST_F", "TEST_P", "INSTANTIATE_TEST_SUITE_P", "EXPECT_EQ", "EXPECT_NE",
        "EXPECT_TRUE", "EXPECT_FALSE", "EXPECT_NEAR", "EXPECT_THROW", "EXPECT_NO_THROW",
        "ASSERT_EQ", "ASSERT_NE", "ASSERT_TRUE", "SCOPED_TRACE"} : QStringList{});
    openSource(0);
    status_->setText(QStringLiteral("待运行"));

    const auto instructions = QStringLiteral("<b style='color:#9cdbff'>目标</b>　%1"
                                             "<br><b style='color:#99e5b9'>动手</b>　%2")
        .arg(lesson_->goal.toHtmlEscaped(), lesson_->exercise.toHtmlEscaped());
    guide_->setText(instructions);
    updateControls();
}

void Workspace::updateOptions()
{
    options_->clear();
    if (!lesson_)
        return;
    if (!lesson_->prediction.isEmpty() || !lesson_->expected.isEmpty()) {
        options_->addAction(QStringLiteral("查看预测与预期"), this, [this] {
            QMessageBox box(QMessageBox::Information, QStringLiteral("本节对照"), {}, QMessageBox::Ok, this);
            box.setTextFormat(Qt::PlainText);
            const QStringList text{lesson_->prediction, lesson_->expected};
            box.setText(text.join(QStringLiteral("\n\n")).trimmed());
            box.exec();
        });
    }
    auto* reset = options_->addAction(QStringLiteral("恢复起始代码"), this, [this] {
        QTextCursor cursor(editor_->document());
        cursor.select(QTextCursor::Document);
        QFile file(courseFile(currentSource_));
        if (!file.open(QIODevice::ReadOnly | QIODevice::Text))
            return;
        cursor.insertText(QString::fromUtf8(file.readAll()));
        cursor.movePosition(QTextCursor::Start);
        editor_->setTextCursor(cursor);
        editor_->setFocus();
    });
    reset->setEnabled(stage_ == Stage::Idle);
    auto* log = options_->addAction(QStringLiteral("运行日志"), this, [this] {
        openWorkbenchPanel(logPanel_);
    });
    log->setEnabled(!log_->document()->isEmpty());

    if (stage_ != Stage::Idle)
        return;
    if (lesson_->projectTask) {
        options_->addAction(QStringLiteral("返回小节"), this, [this] { select(projectAnchor_); });
        return;
    }
    for (int index = 0; index < course_.lessons.size(); ++index) {
        const auto& other = course_.lessons.at(index);
        if (!std::ranges::any_of(lesson_->practiceTargets, [&other](const auto& target) {
                return target.matches(other);
            })) {
            continue;
        }
        if (other.projectTask) {
            const auto name = QFileInfo(other.source).fileName();
            const QString command = other.arguments.isEmpty() ? name
                : name + QLatin1Char(' ') + other.arguments.join(QLatin1Char(' '));
            options_->addAction(QStringLiteral("运行项目示例 · %1").arg(command), this, [this, index] {
                projectAnchor_ = current_;
                select(index);
            });
        } else if (!other.runnable) {
            const auto path = courseFile(other.source);
            options_->addAction(QStringLiteral("打开 %1").arg(QFileInfo(path).fileName()), this, [path] {
                QDesktopServices::openUrl(QUrl::fromLocalFile(path));
            });
        }
    }
}

int Workspace::adjacentLesson(int direction) const
{
    if (lesson_ && lesson_->projectTask)
        return projectAnchor_;
    for (int index = current_ + direction; index >= 0 && index < course_.lessons.size(); index += direction) {
        const auto& lesson = course_.lessons.at(index);
        if (lesson.runnable && !lesson.projectTask)
            return index;
    }
    return -1;
}

void Workspace::moveLesson(int direction)
{
    select(adjacentLesson(direction));
}

bool Workspace::saveDraft()
{
    if (!lesson_ || currentSource_.isEmpty() || !editor_->document()->isModified())
        return true;
    if (!writeText(draftPath(currentSource_), editor_->toPlainText())) {
        status_->setText(QStringLiteral("无法保存本课代码。请复制你的改动后检查应用数据目录。"));
        return false;
    }
    editor_->document()->setModified(false);
    return true;
}

QString Workspace::draftPath(const QString& source) const
{
    if (source == lesson_->source)
        return practiceData(course_.id).filePath(lesson_->id + ".cpp");
    const auto key = QCryptographicHash::hash(source.toUtf8(), QCryptographicHash::Sha256).toHex().left(16);
    return practiceData(course_.id).filePath(lesson_->id + "/" + QString::fromLatin1(key)
                                            + "-" + QFileInfo(source).fileName());
}

QString Workspace::editableSource(const QString& source) const
{
    QFile saved(draftPath(source));
    if (source == lesson_->source && !saved.exists() && !lesson_->priorDraftId.isEmpty())
        saved.setFileName(practiceData(course_.id).filePath(lesson_->priorDraftId + ".cpp"));
    if (saved.open(QIODevice::ReadOnly | QIODevice::Text)) {
        const auto draft = QString::fromUtf8(saved.readAll());
        if (source != lesson_->source)
            return draft;
        const auto hash = QCryptographicHash::hash(draft.trimmed().toUtf8(), QCryptographicHash::Sha256);
        if (!lesson_->supersededStarterHashes.contains(QString::fromLatin1(hash.toHex())))
            return draft;
    }
    QFile original(courseFile(source));
    return original.open(QIODevice::ReadOnly | QIODevice::Text) ? QString::fromUtf8(original.readAll()) : QString{};
}

void Workspace::openSource(int index)
{
    const auto source = sourcePicker_->itemData(index).toString();
    if (source.isEmpty() || currentSource_ == source)
        return;
    if (!saveDraft()) {
        sourcePicker_->setCurrentIndex(sourcePicker_->findData(currentSource_));
        return;
    }
    currentSource_ = source;
    sourcePicker_->setCurrentIndex(index);
    sourcePicker_->setToolTip(source);
    editor_->setPlainText(editableSource(source));
}

void Workspace::resetTrace()
{
    status_->setStyleSheet({});
    pending_.clear();
    cancellation_.clear();
    runSources_.clear();
    changedSources_.clear();
    log_->clear();
    logPanel_->hide();
    logLink_->hide();
    if (testResults_) {
        activeTest_.clear();
        testObservations_.clear();
        testObservationCount_ = 0;
        testResults_->clear(QStringLiteral("运行本节后可查看测试结果。"));
        return;
    }
    playback_.stop();
    play_->setText(QStringLiteral("播放"));
    frameLine_ = 0;
    frames_.clear();
    liveWidget_ = {};
    const QSignalBlocker block(framePicker_);
    framePicker_->clear();
    replay_->hide();
    if (concurrency_) {
        concurrency_->clear();
        return;
    }
    frameTitle_->clear();
    if (ioProcess_)
        ioProcess_->clear();
    if (evidence_)
        evidence_->clear();
    cards_->clear();
    canvas_->clear();
    picture_->clear();
    if (widgetCourse() && lesson_ && (lesson_->modules.contains("Widgets") || lesson_->nativeGraphics))
        output_->setCurrentWidget(picture_);
    else
        output_->setCurrentWidget(cards_);
}

void Workspace::startRun()
{
    if (stage_ != Stage::Idle || !lesson_ || !lesson_->runnable || !saveDraft())
        return;

    resetTrace();
    const auto cache = QStandardPaths::writableLocation(QStandardPaths::CacheLocation);
    if (cache.isEmpty() || !QDir().mkpath(cache)) {
        finishRun(QStringLiteral("无法创建运行缓存目录。"), false);
        return;
    }
    if (!testResults_ || !scratch_) {
        scratch_ = std::make_unique<QTemporaryDir>(QDir(cache).filePath("run-XXXXXX"));
        if (!scratch_->isValid()) {
            scratch_.reset();
            finishRun(QStringLiteral("无法创建本次运行目录。"), false);
            return;
        }
    }

    const QDir work(scratch_->path());
    if (testResults_) {
        QFile report(work.filePath("gtest-results.xml"));
        if (report.exists() && !report.remove()) {
            finishRun(QStringLiteral("无法清除上次的测试报告。"), false);
            return;
        }
    }
    const auto source = work.filePath("main.cpp");
    auto code = currentSource_ == lesson_->source ? editor_->toPlainText() : editableSource(lesson_->source);
    runSources_.insert(lesson_->source, code);
    code.replace(QStringLiteral("@NODE_VALUE@"), QString::number(input_->value()));
    if (!writeText(source, code)) {
        finishRun(QStringLiteral("无法写入临时练习源码。"), false);
        return;
    }
    auto extraSources = lesson_->extraSources;
    auto includes = lesson_->includes;
    auto shaders = lesson_->shaders;
    for (auto& shader : shaders)
        shader = courseFile(shader);
    for (const auto& file : lesson_->editableSources) {
        const QString original = courseFile(file);
        const auto copy = work.filePath("project/" + file);
        const auto code = currentSource_ == file ? editor_->toPlainText() : editableSource(file);
        runSources_.insert(file, code);
        if (!writeText(copy, code)) {
            finishRun(QStringLiteral("无法写入本次项目源码：%1").arg(file), false);
            return;
        }
        const auto index = extraSources.indexOf(original);
        if (index >= 0)
            extraSources[index] = copy;
        const auto shader = shaders.indexOf(original);
        if (shader >= 0)
            shaders[shader] = copy;
        includes.append(QFileInfo(original).absolutePath());
        includes.prepend(QFileInfo(copy).absolutePath());
    }
    if (!lesson_->editableSources.isEmpty()) {
        const QDir repository(repositoryPath());
        for (const auto& directory : lesson_->includes) {
            const auto copy = work.filePath("project/" + repository.relativeFilePath(directory));
            if (QDir(copy).exists())
                includes.prepend(copy);
        }
        // Quoted includes search a source file's directory before include paths.
        // When a header is edited, compile its same-directory source from the same copy.
        for (auto& original : extraSources) {
            if (!original.startsWith(repository.absolutePath() + "/"))
                continue;
            const QFileInfo file(original);
            if (QStringList{"h", "hh", "hpp", "hxx"}.contains(file.suffix(), Qt::CaseInsensitive))
                continue;
            const auto copiedDirectory = work.filePath("project/" + repository.relativeFilePath(file.absolutePath()));
            if (!QDir(copiedDirectory).exists())
                continue;
            const auto copiedFile = QDir(copiedDirectory).filePath(file.fileName());
            if (!QFile::exists(copiedFile) && !QFile::copy(original, copiedFile)) {
                finishRun(QStringLiteral("无法复制本节的编译依赖：%1").arg(file.fileName()), false);
                return;
            }
            original = copiedFile;
        }
    }
    includes.removeDuplicates();
    if (fileInput_ && !fileInput_->toPlainText().isEmpty()
        && !writeText(work.filePath("exercise-input.txt"), fileInput_->toPlainText())) {
        finishRun(QStringLiteral("无法写入本次运行的标准输入。"), false);
        return;
    }

    const auto kit = QStringLiteral(LEARNING_QT_KIT);
    const auto generator = QStringLiteral(LEARNING_GENERATOR);
    const auto compiler = QStringLiteral(LEARNING_COMPILER);
    const bool needsCompilerEnvironment = !generator.startsWith("Visual Studio");
    const auto msvc = needsCompilerEnvironment ? qt_msvc::discoverMsvcToolchain(compiler) : std::nullopt;
    auto env = QProcessEnvironment::systemEnvironment();
    if (msvc)
        env = msvc->environment;
    env.insert("QT_QPA_PLATFORM", "offscreen");
    if (lesson_->nativeGraphics || lesson_->interactive) {
#ifdef Q_OS_WIN
        env.insert("QT_QPA_PLATFORM", "windows");
#else
        env.remove("QT_QPA_PLATFORM");
#endif
    }
#ifdef Q_OS_WIN
    if (env.value("QT_QPA_FONTDIR").isEmpty()
        && (lesson_->modules.contains("Widgets") || lesson_->modules.contains("Gui"))) {
        const auto fonts = QDir(env.value("SystemRoot")).filePath("Fonts");
        if (QDir(fonts).isAbsolute() && QDir(fonts).exists())
            env.insert("QT_QPA_FONTDIR", fonts);
    }
#endif
    env.insert("QT_PLUGIN_PATH", kit + "/plugins");
    if (!lesson_->outcomes.isEmpty() && lesson_->modules.contains("WebEngineWidgets")
        && env.value("QTWEBENGINE_CHROMIUM_FLAGS").isEmpty())
        env.insert("QTWEBENGINE_CHROMIUM_FLAGS", "--disable-gpu");
    env.insert("PATH", QDir::toNativeSeparators(kit + "/bin")
                      + QDir::listSeparator() + env.value("PATH"));
    process_.setProcessEnvironment(env);
    process_.setWorkingDirectory(work.absolutePath());
    process_.setStandardInputFile(QProcess::nullDevice());
    cancellation_.clear();
    const auto platform = QStringLiteral(LEARNING_PLATFORM);
    const auto toolset = QStringLiteral(LEARNING_TOOLSET);
    QStringList arguments{"-S", courseFile("tools/learning-workbench/runner"), "-B", work.filePath("build"),
        "-G", generator, "-DEXERCISE_SOURCE=" + source,
        "-DEXERCISE_STANDARD=" + QString::number(lesson_->standard),
        "-DEXERCISE_QT=" + lesson_->modules.join(';'),
        "-DEXERCISE_EXTRA_SOURCES=" + extraSources.join(';'),
        "-DEXERCISE_INCLUDE=" + includes.join(';'),
        "-DQT_LEARNING_QT_PREFIX_OVERRIDE=" + kit};
    if (lesson_->googleTest)
        arguments << "-DEXERCISE_GTEST=ON";
    if (widgetCourse() && lesson_->modules.contains("Widgets") && !lesson_->nativeGraphics)
        arguments << "-DEXERCISE_WIDGET_PREVIEW=ON";
    if (lesson_->sockets)
        arguments << "-DEXERCISE_SOCKETS=ON";
    if (lesson_->automoc)
        arguments << "-DEXERCISE_AUTOMOC=ON";
    if (!shaders.isEmpty())
        arguments << "-DEXERCISE_SHADERS=" + shaders.join(';');
    if (!platform.isEmpty())
        arguments << "-A" << platform;
    if (!toolset.isEmpty())
        arguments << "-T" << toolset;
    if (needsCompilerEnvironment) {
        arguments << "-DCMAKE_BUILD_TYPE=Debug" << "-DCMAKE_CXX_COMPILER=" + compiler;
        if (generator.contains("Ninja"))
            arguments << "-DCMAKE_MAKE_PROGRAM=" + QStringLiteral(LEARNING_MAKE_PROGRAM);
        if (msvc && !msvc->resourceCompiler.isEmpty())
            arguments << "-DCMAKE_RC_COMPILER=" + msvc->resourceCompiler;
        if (msvc && !msvc->manifestTool.isEmpty())
            arguments << "-DCMAKE_MT=" + msvc->manifestTool;
    }
    status_->setText(testResults_ ? QStringLiteral("正在配置测试工程…")
                                  : QStringLiteral("正在配置本课…"));
    if (testResults_)
        testResults_->clear(QStringLiteral("等待 GoogleTest 报告…"));
    startProcess(Stage::Configure, QStringLiteral(LEARNING_CMAKE), arguments);
}

void Workspace::startProcess(Stage stage, const QString& program, const QStringList& args)
{
    stage_ = stage;
    phaseClock_.start();
    if (evidence_) {
        const auto name = stage == Stage::Configure ? QStringLiteral("CMake 配置")
            : stage == Stage::Build ? QStringLiteral("编译与链接") : QStringLiteral("运行程序");
        evidence_->startPhase(name);
    }
    log_->appendPlainText(program + " " + args.join(' '));
    updateControls();
    timeout_.start(stage == Stage::Run ? 15000 : 75000);
    process_.start(program, args);
}

void Workspace::finishProcess(int code, QProcess::ExitStatus processStatus)
{
    readOutput(true);
    const bool hadLiveWidget = !liveWidget_.isEmpty();
    if (hadLiveWidget) {
        liveWidget_["kind"] = "picture";
        liveWidget_["message"] = QStringLiteral("窗口最后状态");
        addFrame(liveWidget_);
        liveWidget_ = {};
    }
    if (concurrency_ && stage_ == Stage::Run)
        concurrency_->finish(code, processStatus == QProcess::NormalExit, !cancellation_.isEmpty());
    if (evidence_)
        evidence_->finishPhase(phaseClock_.elapsed(), cancellation_.isEmpty() && processStatus == QProcess::NormalExit && code == 0);
    if (!cancellation_.isEmpty()) {
        finishRun(cancellation_, hadLiveWidget);
        return;
    }
    if (processStatus != QProcess::NormalExit || code != 0) {
        const QString reason = stage_ == Stage::Configure ? QStringLiteral("配置失败")
            : stage_ == Stage::Build ? QStringLiteral("编译失败") : QStringLiteral("程序退出");
        finishRun(QStringLiteral("%1 · 退出码 %2").arg(reason).arg(code), false);
        return;
    }

    const QDir build(QDir(scratch_->path()).filePath("build"));
    if (stage_ == Stage::Configure) {
        status_->setText(testResults_ ? QStringLiteral("正在编译测试…")
                                      : QStringLiteral("正在编译本课…"));
        startProcess(Stage::Build, QStringLiteral(LEARNING_CMAKE),
                     {"--build", build.absolutePath(), "--config", "Debug", "--parallel", "2"});
    } else if (stage_ == Stage::Build) {
#ifdef Q_OS_WIN
        const auto executable = build.filePath("bin/Debug/exercise.exe");
#else
        const auto executable = build.filePath("bin/Debug/exercise");
#endif
        status_->setText(testResults_ ? QStringLiteral("正在运行 GoogleTest…")
                                      : QStringLiteral("正在执行本课代码…"));
        QStringList arguments = lesson_->arguments;
        if (lesson_->googleTest)
            arguments << "--gtest_color=no" << "--gtest_output=xml:gtest-results.xml";
        if (fileArguments_)
            arguments += QProcess::splitCommand(fileArguments_->text());
        const auto inputFile = QDir(scratch_->path()).filePath("exercise-input.txt");
        if (QFileInfo::exists(inputFile))
            process_.setStandardInputFile(inputFile);
        startProcess(Stage::Run, executable, arguments);
    } else if (testResults_) {
        finishRun(QStringLiteral("GoogleTest 执行完成。"), true);
    } else {
        const auto failed = std::count_if(frames_.cbegin(), frames_.cend(), [](const QJsonObject& frame) {
            return frame.value("failed").toBool();
        });
        finishRun(failed > 0 ? QStringLiteral("执行完毕，%1 项检查有差异。已定位到第一项。").arg(failed)
            : QStringLiteral("运行完成，记录了 %1 个步骤。").arg(frames_.size()), true);
    }
}

void Workspace::finishRun(const QString& message, bool success)
{
    const bool executed = stage_ == Stage::Run && scratch_;
    stage_ = Stage::Idle;
    timeout_.stop();
    log_->appendPlainText(message);
    status_->setText(message);
    bool passed = success;
    bool diagnostics = !success;
    if (testResults_) {
        auto report = executed && cancellation_.isEmpty()
            ? readGtestReport(QDir(scratch_->path()).filePath("gtest-results.xml"),
                              QDir(scratch_->path()).filePath("main.cpp"), testObservations_)
            : std::nullopt;
        if (report) {
            status_->setText(testResults_->showReport(*report, priorTestReport_));
            const bool failedCase = std::ranges::any_of(*report, [](const auto& test) {
                return test.outcome == GtestCase::Outcome::Failed;
            });
            passed = success && !failedCase;
            diagnostics = !success && !failedCase;
            priorTestReport_ = std::move(report);
        } else {
            if (executed && success)
                status_->setText(QStringLiteral("没有收到 GoogleTest 报告"));
            testResults_->clear({});
            passed = false;
            diagnostics = true;
        }
    } else {
        if (course_.id == "io" && executed) {
            auto files = readIoOutputs(scratch_->path());
            cards_->showFiles(files, priorIoFiles_);
            if (success && frames_.isEmpty())
                status_->setText(QStringLiteral("运行完成 · 生成 %1 个文件").arg(files.files.size()));
            if (cancellation_.isEmpty())
                priorIoFiles_ = std::move(files);
        }
        const auto failed = std::find_if(frames_.cbegin(), frames_.cend(), [](const auto& frame) {
            return frame.value("failed").toBool();
        });
        const bool missingOutcome = lesson_ && std::ranges::any_of(lesson_->outcomes, [this](const ProjectOutcome& outcome) {
            return std::ranges::none_of(frames_, [&outcome](const QJsonObject& frame) {
                return frame.value("checkpoint").toString() == outcome.id;
            });
        });
        if (success && missingOutcome)
            status_->setText(QStringLiteral("运行完成，部分项目验收项尚未执行。"));
        passed = success && failed == frames_.cend() && !missingOutcome;
        diagnostics = !success && failed == frames_.cend();
        if (!frames_.isEmpty()) {
            const bool project = !lesson_->outcomes.isEmpty() || lesson_->nativeGraphics;
            auto current = (concurrency_ || ioProcess_ || project) ? frames_.size() - 1 : 0;
            if (failed != frames_.cend())
                current = failed - frames_.cbegin();
            if (widgetCourse() && (project || failed == frames_.cend())) {
                const auto picture = std::find_if(frames_.crbegin(), frames_.crend(), [](const QJsonObject& frame) {
                    return frame.value("kind").toString() == "picture";
                });
                if (picture != frames_.crend())
                    current = frames_.size() - 1 - (picture - frames_.crbegin());
            }
            showFrame(static_cast<int>(current));
        } else if (cards_) {
            cards_->hideStep(true);
        }
    }
    status_->setStyleSheet(passed ? QStringLiteral("color: #b1f5ca;")
                                  : QStringLiteral("color: #ffb3bd;"));
    logLink_->setVisible(diagnostics);
    if (!testResults_)
        scratch_.reset();
    updateControls();
}

void Workspace::locateSource(int line)
{
    openSource(0);
    const QTextBlock block = editor_->document()->findBlockByNumber(line - 1);
    if (block.isValid()) {
        editor_->setTextCursor(QTextCursor(block));
        editor_->centerCursor();
        editor_->setFocus();
    }
}

void Workspace::readOutput(bool flush)
{
    const auto priorFrames = frames_.size();
    pending_ += process_.readAllStandardOutput();
    if (flush && !pending_.isEmpty() && !pending_.endsWith('\n'))
        pending_ += '\n';

    while (!pending_.isEmpty()) {
        const auto newline = pending_.indexOf('\n');
        if (newline < 0 && pending_.size() <= lineLimit)
            break;

        const auto length = newline < 0 ? lineLimit : qMin(newline, lineLimit);
        const QByteArray line = pending_.left(length).trimmed();
        pending_.remove(0, length + (newline == length ? 1 : 0));
        if (line.isEmpty())
            continue;
        if (stage_ != Stage::Run) {
            log_->appendPlainText(decodeLog(line));
            continue;
        }
        if (line.startsWith("TRACE ")) {
            const auto document = QJsonDocument::fromJson(line.mid(6));
            if (document.isObject()) {
                if (testResults_) {
                    if (!activeTest_.isEmpty() && testObservationCount_ < frameLimit) {
                        testObservations_[activeTest_].append(document.object());
                        ++testObservationCount_;
                        if (testObservationCount_ == frameLimit)
                            log_->appendPlainText(QStringLiteral("后续观测超过显示上限。"));
                    } else {
                        log_->appendPlainText(decodeLog(line));
                    }
                } else if (widgetCourse() && document.object().value("kind").toString() == "live-widget") {
                    const bool first = liveWidget_.isEmpty();
                    liveWidget_ = document.object();
                    picture_->showFrame(liveWidget_);
                    output_->setCurrentWidget(picture_);
                    if (first) {
                        timeout_.stop();
                        status_->setText(lesson_->interactive
                            ? QStringLiteral("游戏运行中 · 在原窗口操作，右侧同步显示画面")
                            : QStringLiteral("界面运行中 · 点击控件查看属性，停止后可继续编辑"));
                    }
                } else {
                    addFrame(document.object());
                }
                continue;
            }
        }
        if (lesson_ && lesson_->googleTest) {
            const auto text = decodeLog(line);
            if (line.startsWith("[ RUN      ]")) {
                activeTest_ = text.mid(12).trimmed();
                status_->setText(QStringLiteral("正在执行 · %1").arg(activeTest_));
            } else if (line.startsWith("[       OK ]") || line.startsWith("[  FAILED  ]")
                     || line.startsWith("[  SKIPPED ]"))
                activeTest_.clear();
            log_->appendPlainText(text);
        } else {
            if (course_.id == "io")
                log_->appendPlainText(decodeLog(line));
            addFrame({{"kind", "stdout"}, {"message", QStringLiteral("程序输出")},
                       {"rows", QJsonArray{QJsonArray{QStringLiteral("这一行"), decodeLog(line)}}}});
        }
    }
    if (!flush && frames_.size() != priorFrames) {
        if (concurrency_)
            concurrency_->followLive();
        else if (stage_ == Stage::Run && (ioProcess_ || evidence_ || (widgetCourse() && liveWidget_.isEmpty())))
            showFrame(static_cast<int>(frames_.size() - 1));
    }
}

void Workspace::addFrame(const QJsonObject& frame)
{
    if (!framePicker_ || frames_.size() == frameLimit)
        return;
    frames_.append(frame);
    if (concurrency_)
        concurrency_->append(frame);
    if (ioProcess_)
        ioProcess_->append(frame);
    if (frames_.size() == frameLimit)
        log_->appendPlainText(QStringLiteral("已达到 %1 步，后续记录已省略。").arg(frameLimit));
    QString label = frame.value("message").toString();
    if (frame.value("kind").toString() == "stdout")
        label = frame.value("rows").toArray().at(0).toArray().at(1).toString();
    const QSignalBlocker block(framePicker_);
    framePicker_->addItem(QStringLiteral("%1 · %2").arg(frames_.size()).arg(label.left(112)));
}

void Workspace::showFrame(int index)
{
    if (index < 0 || index >= frames_.size())
        return;
    const auto& frame = frames_.at(index);
    const QSignalBlocker block(framePicker_);
    framePicker_->setCurrentIndex(index);
    frameLine_ = frame.value("line").toInt();
    if (concurrency_) {
        concurrency_->showEvent(index);
        updateControls();
        return;
    }
    const QString kind = frame.value("kind").toString();
    if (ioProcess_)
        ioProcess_->showEvent(index, frame);
    if (evidence_)
        evidence_->setTrace(frames_, index);
    frameTitle_->setText(kind == "stdout" ? QString{} : frame.value("message").toString());
    if (kind == "picture") {
        output_->setCurrentWidget(picture_);
        picture_->showFrame(frame);
    } else if (frame.contains("rows")) {
        cards_->showStep(frame, index > 0 ? frames_.at(index - 1) : QJsonObject{});
        output_->setCurrentWidget(cards_);
    } else {
        canvas_->setFrame(frame);
        output_->setCurrentIndex(1);
    }
    updateControls();
}

bool Workspace::widgetCourse() const
{
    return course_.id == "qt" || course_.id == "studio"
        || (lesson_ && (lesson_->nativeGraphics || lesson_->interactive
            || (!lesson_->outcomes.isEmpty() && lesson_->modules.contains("Widgets"))));
}

void Workspace::updateControls()
{
    const bool idle = stage_ == Stage::Idle;
    const bool editable = lesson_ && lesson_->runnable;
    chapters_->setEnabled(idle && chapters_->count() > 0);
    lessons_->setEnabled(idle && lessons_->count() > 0);
    sourcePicker_->setEnabled(idle);
    previous_->setEnabled(idle && adjacentLesson(-1) >= 0);
    next_->setEnabled(idle && adjacentLesson(1) >= 0);
    project_->setEnabled(idle);
    run_->setVisible(idle);
    run_->setEnabled(idle && editable);
    stop_->setVisible(!idle);
    editor_->setReadOnly(!idle);
    input_->setVisible(editable && !editor_->document()->find("@NODE_VALUE@").isNull());
    input_->setEnabled(idle);
    if (fileInput_) {
        fileInput_->setEnabled(idle);
        fileArguments_->setEnabled(idle);
    }

    if (runSources_.contains(currentSource_)) {
        if (editor_->toPlainText() == runSources_.value(currentSource_))
            changedSources_.remove(currentSource_);
        else
            changedSources_.insert(currentSource_);
    }
    const bool matchingSource = idle && !runSources_.isEmpty() && changedSources_.isEmpty();
    if (picture_)
        picture_->setSourceChanged(idle && !runSources_.isEmpty() && !matchingSource);
    if (testResults_) {
        testResults_->setSourceCurrent(matchingSource);
        return;
    }
    const bool multiStep = frames_.size() > 1;
    const bool sourceLink = matchingSource && frameLine_ > 0;
    replay_->setVisible(idle && (multiStep || sourceLink));
    framePicker_->setVisible(multiStep && !concurrency_ && !ioProcess_);
    play_->setVisible(multiStep && playbackUseful_);
    sourceLine_->setVisible(sourceLink);
    if (frameTitle_)
        frameTitle_->setVisible(idle && !multiStep && !frameTitle_->text().isEmpty());
}
