#include "workspace.hpp"
#include "code_editor.hpp"
#include "visual_canvas.hpp"
#include "../../common/qt_msvc_environment.hpp"

#include <QDir>
#include <QDirIterator>
#include <QEvent>
#include <QFile>
#include <QFileInfo>
#include <QHeaderView>
#include <QColor>
#include <QComboBox>
#include <QCryptographicHash>
#include <QJsonArray>
#include <QJsonDocument>
#include <QLabel>
#include <QLineEdit>
#include <QListWidget>
#include <QPlainTextEdit>
#include <QPixmap>
#include <QPushButton>
#include <QSaveFile>
#include <QSignalBlocker>
#include <QSlider>
#include <QSpinBox>
#include <QSplitter>
#include <QStackedWidget>
#include <QStandardPaths>
#include <QStringDecoder>
#include <QTableWidget>
#include <QTabWidget>
#include <QTextBrowser>
#include <QTreeWidget>
#include <QVBoxLayout>
#include <QTextBlock>
#include <QXmlStreamReader>
#include <algorithm>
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
    if (error.isEmpty() && course_.id.isEmpty())
        error = QStringLiteral("找不到所选项目的练习目录：%1").arg(courseId);
    setWindowTitle(course_.title);
    const bool chapterNavigation = course_.chapterNavigation;
    resize(chapterNavigation ? QSize(1280, 800) : QSize(1420, 880));
    setMinimumSize(chapterNavigation ? QSize(920, 610) : QSize(1000, 660));

    auto* root = new QWidget;
    auto* layout = new QVBoxLayout(root);
    if (chapterNavigation) {
        layout->setContentsMargins(12, 10, 12, 10);
        layout->setSpacing(8);
    }
    auto* toolbar = new QHBoxLayout;
    previous_ = new QPushButton(QStringLiteral("上一课"));
    next_ = new QPushButton(QStringLiteral("下一课"));
    heading_ = new QLabel;
    heading_->setTextFormat(Qt::PlainText);
    heading_->setObjectName("lessonTitle");
    heading_->setWordWrap(true);
    input_ = new QSpinBox;
    input_->setRange(-999, 999);
    input_->setValue(5);
    input_->setPrefix(QStringLiteral("输入 "));
    input_->setAccessibleName(QStringLiteral("练习输入值"));
    run_ = new QPushButton(QStringLiteral("编译并运行"));
    run_->setObjectName("runLesson");
    stop_ = new QPushButton(QStringLiteral("停止"));
    if (chapterNavigation) {
        previous_->setText(QStringLiteral("上一节"));
        next_->setText(QStringLiteral("下一节"));
        chapters_ = new QComboBox;
        chapters_->setObjectName(QStringLiteral("chapterPicker"));
        chapters_->setAccessibleName(QStringLiteral("章节"));
        chapters_->setSizeAdjustPolicy(QComboBox::AdjustToMinimumContentsLengthWithIcon);
        chapters_->setMinimumContentsLength(16);
        lessons_ = new QComboBox;
        lessons_->setObjectName(QStringLiteral("lessonPicker"));
        lessons_->setAccessibleName(QStringLiteral("小节"));
        lessons_->setSizeAdjustPolicy(QComboBox::AdjustToMinimumContentsLengthWithIcon);
        lessons_->setMinimumContentsLength(18);
        toolbar->addWidget(new QLabel(QStringLiteral("章节")));
        toolbar->addWidget(chapters_);
        toolbar->addWidget(new QLabel(QStringLiteral("小节")));
        toolbar->addWidget(lessons_, 1);
        toolbar->addWidget(previous_);
        toolbar->addWidget(next_);
    } else {
        toolbar->addWidget(previous_);
        toolbar->addWidget(next_);
        toolbar->addWidget(heading_, 1);
    }
    toolbar->addWidget(input_);
    toolbar->addWidget(run_);
    toolbar->addWidget(stop_);
    layout->addLayout(toolbar);

    auto* view = new QSplitter;
    QLineEdit* lessonSearch = nullptr;
    if (chapterNavigation) {
        view->setHandleWidth(10);
    } else {
        tree_ = new QTreeWidget;
        tree_->setObjectName("courseTree");
        tree_->setHeaderLabel(course_.title);
        tree_->setMinimumWidth(200);
        auto* navigation = new QWidget;
        auto* navigationLayout = new QVBoxLayout(navigation);
        navigationLayout->setContentsMargins(0, 0, 0, 0);
        lessonSearch = new QLineEdit;
        lessonSearch->setObjectName(QStringLiteral("lessonSearch"));
        lessonSearch->setPlaceholderText(QStringLiteral("搜索课题或资料"));
        lessonSearch->setClearButtonEnabled(true);
        navigationLayout->addWidget(lessonSearch);
        navigationLayout->addWidget(tree_, 1);
        view->addWidget(navigation);
    }
    view->setChildrenCollapsible(false);

    auto* code = new QWidget;
    auto* codeLayout = new QVBoxLayout(code);
    codeLayout->setContentsMargins(chapterNavigation ? 0 : 7, 0, chapterNavigation ? 0 : 7, 0);
    if (chapterNavigation)
        codeLayout->addWidget(heading_);
    guide_ = new QLabel;
    guide_->setObjectName("lessonGuide");
    guide_->setWordWrap(true);
    guide_->setTextFormat(Qt::RichText);
    guide_->setTextInteractionFlags(Qt::TextBrowserInteraction);
    reveal_ = new QPushButton(QStringLiteral("查看预期结果"));
    reveal_->setObjectName(QStringLiteral("revealExpected"));
    reveal_->setCheckable(true);
    sourcePanel_ = new QStackedWidget;
    editor_ = new CodeEditor;
    editor_->setPlaceholderText(QStringLiteral("在这里修改本课源码。Ctrl+空格可打开代码补全。"));
    if (chapterNavigation)
        editor_->setLineWrapMode(QPlainTextEdit::WidgetWidth);
    reader_ = new QTextBrowser;
    reader_->setOpenLinks(false);
    sourcePanel_->addWidget(editor_);
    sourcePanel_->addWidget(reader_);
    auto* reset = new QPushButton(QStringLiteral("重置本课代码"));
    reset->setObjectName("resetDraft");
    reset->setToolTip(QStringLiteral("替换为课程提供的起始代码。可用 Ctrl+Z 撤销。"));
    codeLayout->addWidget(guide_);
    if (chapterNavigation) {
        auto* codeTools = new QHBoxLayout;
        codeTools->addWidget(new QLabel(QStringLiteral("本节代码")));
        codeTools->addStretch(1);
        codeTools->addWidget(reveal_);
        codeTools->addWidget(reset);
        codeLayout->addLayout(codeTools);
    } else {
        codeLayout->addWidget(reveal_, 0, Qt::AlignLeft);
    }
    codeLayout->addWidget(sourcePanel_, 1);
    if (course_.id == "io") {
        fileArguments_ = new QLineEdit;
        fileArguments_->setObjectName("fileArguments");
        fileArguments_->setPlaceholderText(QStringLiteral("运行参数，可留空。含空格的参数用双引号包住"));
        fileInput_ = new QPlainTextEdit;
        fileInput_->setObjectName("fileInput");
        fileInput_->setPlaceholderText(QStringLiteral("标准输入，可留空"));
        fileInput_->setMaximumHeight(72);
        codeLayout->addWidget(fileArguments_);
        codeLayout->addWidget(fileInput_);
    }
    if (!chapterNavigation)
        codeLayout->addWidget(reset, 0, Qt::AlignLeft);
    view->addWidget(code);

    auto* feedback = new QWidget;
    auto* feedbackLayout = new QVBoxLayout(feedback);
    feedbackLayout->setContentsMargins(chapterNavigation ? 0 : 7, 0, 0, 0);
    status_ = new QLabel;
    status_->setTextFormat(Qt::PlainText);
    status_->setObjectName("runStatus");
    status_->setWordWrap(true);
    frameTitle_ = new QLabel;
    frameTitle_->setTextFormat(Qt::PlainText);
    frameTitle_->setObjectName("frameTitle");
    frameTitle_->setWordWrap(true);
    feedbackLayout->addWidget(status_);
    feedbackLayout->addWidget(frameTitle_);

    output_ = new QStackedWidget;
    values_ = new QTableWidget(0, 2);
    values_->setObjectName("frameValues");
    values_->setHorizontalHeaderLabels({course_.view.value(1, QStringLiteral("观测项")),
                                        course_.view.value(2, QStringLiteral("实际值"))});
    if (course_.view.value(3) == "inspect") {
        values_->setColumnCount(3);
        values_->setHorizontalHeaderItem(2, new QTableWidgetItem(QStringLiteral("上一步")));
        values_->horizontalHeader()->setSectionResizeMode(2, QHeaderView::Stretch);
    }
    values_->horizontalHeader()->setSectionResizeMode(0, QHeaderView::ResizeToContents);
    values_->horizontalHeader()->setSectionResizeMode(1, QHeaderView::Stretch);
    values_->verticalHeader()->hide();
    values_->setWordWrap(true);
    values_->setEditTriggers(QAbstractItemView::NoEditTriggers);
    canvas_ = new VisualCanvas;
    canvas_->setMinimumSize(260, 220);
    output_->addWidget(values_);
    output_->addWidget(canvas_);
    picture_ = new QLabel;
    picture_->setObjectName("widgetPreview");
    picture_->setAlignment(Qt::AlignCenter);
    picture_->setStyleSheet("background: #1e1e1e;");
    picture_->setMinimumSize(100, 100);
    picture_->setSizePolicy(QSizePolicy::Ignored, QSizePolicy::Ignored);
    picture_->installEventFilter(this);
    output_->addWidget(picture_);

    auto* timelineControls = new QHBoxLayout;
    back_ = new QPushButton(QStringLiteral("上一步"));
    step_ = new QPushButton(QStringLiteral("下一步"));
    play_ = new QPushButton(QStringLiteral("播放"));
    sourceLine_ = new QPushButton(QStringLiteral("定位代码"));
    sourceLine_->setObjectName(QStringLiteral("frameSource"));
    sourceLine_->setToolTip(QStringLiteral("定位生成当前观测的代码行"));
    scrubber_ = new QSlider(Qt::Horizontal);
    scrubber_->setAccessibleName(QStringLiteral("执行时间线"));
    timelineControls->addWidget(back_);
    timelineControls->addWidget(step_);
    timelineControls->addWidget(play_);
    timelineControls->addWidget(scrubber_, 1);
    timelineControls->addWidget(sourceLine_);
    feedbackLayout->addLayout(timelineControls);

    tabs_ = new QTabWidget;
    timeline_ = new QListWidget;
    timeline_->setObjectName("runTimeline");
    log_ = new QPlainTextEdit;
    log_->setObjectName("runLog");
    log_->setReadOnly(true);
    log_->setMaximumBlockCount(1000);
    tabs_->addTab(timeline_, course_.view.value(0, QStringLiteral("执行步骤")));
    tabs_->addTab(log_, QStringLiteral("构建与运行"));
    tabs_->setMinimumHeight(105);
    if (chapterNavigation) {
        auto* observations = new QSplitter(Qt::Vertical);
        observations->setChildrenCollapsible(false);
        observations->setHandleWidth(10);
        observations->addWidget(output_);
        observations->addWidget(tabs_);
        observations->setSizes({440, 180});
        feedbackLayout->insertWidget(2, observations, 1);
    } else if (course_.view.value(3) == "timeline") {
        feedbackLayout->insertWidget(2, tabs_, 1);
        feedbackLayout->addWidget(output_, 1);
    } else {
        feedbackLayout->insertWidget(2, output_, 1);
        feedbackLayout->addWidget(tabs_);
    }
    view->addWidget(feedback);

    if (chapterNavigation) {
        view->setStretchFactor(0, 1);
        view->setStretchFactor(1, 1);
        view->setSizes({650, 560});
    } else {
        view->setStretchFactor(1, 1);
        view->setStretchFactor(2, 1);
        view->setSizes(course_.view.value(3) == "inspect"
            ? QList<int>{215, 720, 465} : QList<int>{230, 570, 600});
    }
    layout->addWidget(view, 1);
    setCentralWidget(root);

    QString appearance = QStringLiteral(R"css(
        QMainWindow, QWidget { background: #242528; color: #ececf2; font-family: "Segoe UI", "Microsoft YaHei UI"; }
        #lessonTitle { font-size: 15px; font-weight: bold; padding: 4px; }
        #lessonGuide, #runStatus { background: #302843; border: 1px solid #58486e; border-radius: 4px; padding: 8px; }
        #frameTitle { color: #d1c5ea; padding: 4px; }
        QTreeWidget, QPlainTextEdit, QTextBrowser, QTableWidget, QListWidget {
            background: #1e1e1e; border: 1px solid #42434b; selection-background-color: #4e3e66;
        }
        QPlainTextEdit#codeEditor { font-family: "Cascadia Mono", "Consolas"; font-size: 10pt; }
        QTreeView::item { padding: 3px; }
        QPushButton, QSpinBox, QTabBar::tab { background: #33343a; border: 1px solid #525461; padding: 5px 8px; }
        QPushButton:disabled { color: #898a94; }
        QPushButton#runLesson:enabled { background: #4d3e69; }
        QHeaderView::section { background: #303139; color: #ececf2; border: 1px solid #42434b; padding: 4px; }
        QTabBar::tab:selected { background: #4d3e69; }
    )css");
    if (chapterNavigation) {
        appearance += QStringLiteral(R"css(
            QMainWindow, QWidget { background: #20242b; color: #edf3fc; }
            #lessonTitle { color: #99e6ff; font-size: 18px; padding: 2px 0; }
            #lessonGuide { background: #252e3c; border-color: #394e68; padding: 9px; }
            #runStatus { color: #acdbff; background: #243446; border-color: #3d5570; }
            #frameTitle { color: #fbd58b; }
            QPlainTextEdit, QTableWidget, QListWidget { background: #181d25; border-color: #425166; }
            QComboBox { background: #2b3545; border: 1px solid #5a7091; border-radius: 4px; padding: 5px 8px; }
            QComboBox QAbstractItemView { background: #242f40; color: #f1f6ff;
                selection-background-color: #315b80; selection-color: #ffffff; }
            QPushButton#runLesson:enabled { background: #276075; border-color: #4e91aa; color: #ffffff; }
            QHeaderView::section { background: #2d3a4e; color: #d8eaff; border-color: #445773; }
            QTabBar::tab:selected, QListWidget::item:selected { background: #344e74; color: #ffffff; }
            QSplitter::handle:hover { background: #526c8c; }
        )css");
    }
    setStyleSheet(appearance);

#ifdef Q_OS_WIN
    process_.setCreateProcessArgumentsModifier([](QProcess::CreateProcessArguments* args) {
        args->flags |= CREATE_NO_WINDOW;
    });
#endif

    if (chapters_) {
        connect(chapters_, &QComboBox::activated, this, [this](int index) {
            select(chapters_->itemData(index).toInt());
        });
        connect(lessons_, &QComboBox::activated, this, [this](int index) {
            select(lessons_->itemData(index).toInt());
        });
    } else {
        connect(tree_, &QTreeWidget::currentItemChanged, this, [this](QTreeWidgetItem* item) {
            if (item && item->data(0, Qt::UserRole).isValid())
                select(item->data(0, Qt::UserRole).toInt());
        });
        connect(lessonSearch, &QLineEdit::textChanged, this, [this](const QString& query) {
            for (int sectionIndex = 0; sectionIndex < tree_->topLevelItemCount(); ++sectionIndex) {
                auto* section = tree_->topLevelItem(sectionIndex);
                bool any = false;
                for (int row = 0; row < section->childCount(); ++row) {
                    auto* item = section->child(row);
                    const bool matches = item->text(0).contains(query.trimmed(), Qt::CaseInsensitive)
                        || item->toolTip(0).contains(query.trimmed(), Qt::CaseInsensitive);
                    item->setHidden(!matches);
                    any |= matches;
                }
                section->setHidden(!any);
                if (!query.trimmed().isEmpty() && any)
                    section->setExpanded(true);
            }
            updateControls();
        });
    }
    connect(reveal_, &QPushButton::toggled, this, &Workspace::updateGuide);
    connect(guide_, &QLabel::linkActivated, this, [this, lessonSearch](const QString& link) {
        bool valid = false;
        const int index = link.toInt(&valid);
        if (!valid || index < 0 || index >= navigation_.size() || stage_ != Stage::Idle)
            return;
        if (lessonSearch)
            lessonSearch->clear();
        goToLesson(index);
    });
    connect(previous_, &QPushButton::clicked, this, [this] { moveLesson(-1); });
    connect(next_, &QPushButton::clicked, this, [this] { moveLesson(1); });
    connect(run_, &QPushButton::clicked, this, &Workspace::startRun);
    connect(reset, &QPushButton::clicked, this, [this] {
        if (!lesson_ || !lesson_->runnable)
            return;
        QTextCursor cursor(editor_->document());
        cursor.select(QTextCursor::Document);
        cursor.insertText(lessonSource(*lesson_));
        saveDraft();
    });
    connect(stop_, &QPushButton::clicked, this, [this] {
        cancellation_ = QStringLiteral("本次运行已停止。");
        process_.kill();
    });
    connect(editor_, &QPlainTextEdit::textChanged, this, &Workspace::updateControls);

    connect(&process_, &QProcess::readyReadStandardOutput, this, [this] { readOutput(); });
    connect(&process_, &QProcess::readyReadStandardError, this, [this] {
        const auto bytes = process_.readAllStandardError();
        log_->appendPlainText(decodeLog(bytes).trimmed());
    });
    connect(&process_, qOverload<int, QProcess::ExitStatus>(&QProcess::finished),
            this, &Workspace::finishProcess);
    connect(&process_, &QProcess::errorOccurred, this, [this](QProcess::ProcessError error) {
        if (error == QProcess::FailedToStart)
            finishRun(process_.errorString(), false);
    });
    timeout_.setSingleShot(true);
    connect(&timeout_, &QTimer::timeout, this, [this] {
        cancellation_ = QStringLiteral("当前步骤超时，已停止。");
        process_.kill();
    });

    const auto stopPlayback = [this] {
        playback_.stop();
        play_->setText(QStringLiteral("播放"));
    };
    const auto nextFrame = [this, stopPlayback] {
        if (timeline_->currentRow() + 1 < frames_.size())
            showFrame(timeline_->currentRow() + 1);
        else
            stopPlayback();
    };
    connect(step_, &QPushButton::clicked, this, [stopPlayback, nextFrame] { stopPlayback(); nextFrame(); });
    connect(back_, &QPushButton::clicked, this, [this, stopPlayback] {
        stopPlayback();
        showFrame(timeline_->currentRow() - 1);
    });
    connect(sourceLine_, &QPushButton::clicked, this, [this, stopPlayback] {
        stopPlayback();
        const QTextBlock block = editor_->document()->findBlockByNumber(frameLine_ - 1);
        if (block.isValid()) {
            editor_->setTextCursor(QTextCursor(block));
            editor_->centerCursor();
            editor_->setFocus();
        }
    });
    connect(play_, &QPushButton::clicked, this, [this, stopPlayback] {
        if (playback_.isActive()) {
            stopPlayback();
            return;
        }
        if (timeline_->currentRow() + 1 >= frames_.size())
            showFrame(0);
        play_->setText(QStringLiteral("暂停"));
        playback_.start(550);
    });
    connect(&playback_, &QTimer::timeout, this, nextFrame);
    connect(scrubber_, &QSlider::valueChanged, this, [this, stopPlayback](int index) {
        stopPlayback();
        showFrame(index);
    });
    connect(timeline_, &QListWidget::currentRowChanged, this, [this, stopPlayback](int index) {
        stopPlayback();
        showFrame(index);
    });

    addNavigation();
    if (course_.lessons.isEmpty()) {
        status_->setText(error);
        updateControls();
    } else {
        QFile progress(practiceData(course_.id).filePath("last-lesson.txt"));
        int index = 0;
        if (progress.open(QIODevice::ReadOnly)) {
            const auto previous = QString::fromUtf8(progress.readAll()).trimmed();
            for (qsizetype candidate = 0; candidate < course_.lessons.size(); ++candidate) {
                if (course_.lessons.at(candidate).id == previous) {
                    index = static_cast<int>(candidate);
                    break;
                }
            }
        }
        goToLesson(index);
    }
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
    if (chapters_) {
        QString section;
        for (qsizetype index = 0; index < course_.lessons.size(); ++index) {
            const auto& lesson = course_.lessons.at(index);
            if (index == 0 || section != lesson.section) {
                section = lesson.section;
                chapters_->addItem(section, index);
            }
        }
        return;
    }
    QTreeWidgetItem* section = nullptr;
    QString sectionName;
    for (qsizetype index = 0; index < course_.lessons.size(); ++index) {
        const auto& lesson = course_.lessons.at(index);
        if (!section || sectionName != lesson.section) {
            sectionName = lesson.section;
            section = new QTreeWidgetItem(tree_, {sectionName});
            section->setFlags(section->flags() & ~Qt::ItemIsSelectable);
        }
        auto* item = new QTreeWidgetItem(section, {lesson.title});
        item->setData(0, Qt::UserRole, index);
        item->setToolTip(0, lesson.runnable ? lesson.goal : lesson.source);
        if (!lesson.runnable)
            item->setForeground(0, QColor("#afaebc"));
        navigation_.append(item);
    }
}

void Workspace::goToLesson(int index)
{
    if (chapters_)
        select(index);
    else
        tree_->setCurrentItem(navigation_.at(index));
}

void Workspace::syncChapterPickers()
{
    if (!chapters_ || !lesson_)
        return;
    const QSignalBlocker chapterSignal(chapters_);
    const QSignalBlocker lessonSignal(lessons_);
    int chapter = 0;
    while (chapter + 1 < chapters_->count() && chapters_->itemData(chapter + 1).toInt() <= current_)
        ++chapter;
    const int first = chapters_->itemData(chapter).toInt();
    const auto end = chapter + 1 < chapters_->count()
        ? chapters_->itemData(chapter + 1).toInt() : course_.lessons.size();
    chapters_->setCurrentIndex(chapter);
    lessons_->clear();
    for (int index = first; index < end; ++index) {
        lessons_->addItem(QStringLiteral("%1. %2").arg(index - first + 1).arg(course_.lessons.at(index).title), index);
    }
    lessons_->setCurrentIndex(current_ - first);
}

void Workspace::select(int index)
{
    if (index < 0 || index >= course_.lessons.size() || index == current_ || stage_ != Stage::Idle)
        return;
    if (!saveDraft()) {
        if (chapters_) {
            syncChapterPickers();
        } else {
            const QSignalBlocker block(tree_);
            tree_->setCurrentItem(navigation_.at(current_));
        }
        return;
    }

    current_ = index;
    lesson_ = &course_.lessons.at(current_);
    if (chapters_) {
        syncChapterPickers();
    } else {
        auto* item = navigation_.at(current_);
        item->parent()->setExpanded(true);
        tree_->scrollToItem(item);
    }
    heading_->setText(lesson_->title);
    reveal_->setChecked(false);
    input_->setValue(lesson_->inputDefault);
    const auto inputLabel = lesson_->inputLabel.isEmpty() ? QStringLiteral("输入") : lesson_->inputLabel;
    input_->setPrefix(inputLabel + QLatin1Char(' '));
    input_->setAccessibleName(inputLabel);
    if (fileInput_) {
        fileInput_->clear();
        fileArguments_->clear();
    }
    resetTrace();
    QString source = lessonSource(*lesson_);

    if (lesson_->runnable) {
        QFile saved(practiceData(course_.id).filePath(lesson_->id + ".cpp"));
        if (saved.open(QIODevice::ReadOnly | QIODevice::Text)) {
            const auto draft = QString::fromUtf8(saved.readAll());
            const auto hash = QCryptographicHash::hash(draft.trimmed().toUtf8(), QCryptographicHash::Sha256);
            // Old unedited examples can otherwise hide the revised lesson indefinitely.
            if (!lesson_->supersededStarterHashes.contains(QString::fromLatin1(hash.toHex())))
                source = draft;
        }
        const bool guided = lesson_->source.contains("/workbench/lessons/");
        editor_->setTraceCompletionsEnabled(guided);
        editor_->addCompletionNamespace(QStringLiteral("lesson"), guided
            ? QStringList{"step", "check", "number", "yes", "diagram", "plot", "widget"} : QStringList{});
        editor_->addCompletionNamespace(QStringLiteral("testing"), lesson_->googleTest
            ? QStringList{"Test", "TestWithParam", "Values", "ValuesIn", "InitGoogleTest"} : QStringList{});
        editor_->setExtraCompletionWords(lesson_->googleTest ? QStringList{
            "TEST", "TEST_F", "TEST_P", "INSTANTIATE_TEST_SUITE_P", "EXPECT_EQ", "EXPECT_NE",
            "EXPECT_TRUE", "EXPECT_FALSE", "EXPECT_NEAR", "EXPECT_THROW", "EXPECT_NO_THROW",
            "ASSERT_EQ", "ASSERT_NE", "ASSERT_TRUE", "SCOPED_TRACE"} : QStringList{});
        editor_->setPlainText(source);
        sourcePanel_->setCurrentWidget(editor_);
        status_->setText(QStringLiteral("可以先运行起始代码，再动手改一处，比较结果。"));
    } else {
        if (lesson_->source.endsWith(".md"))
            reader_->setMarkdown(source);
        else
            reader_->setPlainText(source);
        sourcePanel_->setCurrentWidget(reader_);
        status_->setText(QStringLiteral("阅读资料后，可用「上一课」返回练习。"));
    }

    updateGuide();
    updateControls();
}

void Workspace::updateGuide()
{
    if (!lesson_)
        return;
    reveal_->setVisible(lesson_->runnable && !lesson_->expected.isEmpty());
    reveal_->setText(reveal_->isChecked() ? QStringLiteral("收起预期结果") : QStringLiteral("查看预期结果"));
    if (chapters_) {
        auto guide = QStringLiteral("<b style='color:#9cdbff'>要学会</b>　%1<br>"
                                    "<b style='color:#fbd58b'>先预测</b>　%2<br>"
                                    "<b style='color:#99e5b9'>动手改</b>　%3")
            .arg(lesson_->goal.toHtmlEscaped(), lesson_->prediction.toHtmlEscaped(), lesson_->exercise.toHtmlEscaped());
        if (reveal_->isChecked())
            guide += QStringLiteral("<br><b style='color:#d3bdff'>对照结果</b>　%1").arg(lesson_->expected.toHtmlEscaped());
        guide_->setText(guide);
        return;
    }
    QString guide;
    if (lesson_->runnable) {
        guide = QStringLiteral("<b>学什么</b> %1<br><b>动手改一处</b> %2")
            .arg(lesson_->goal.toHtmlEscaped(), lesson_->exercise.toHtmlEscaped());
        if (!lesson_->prediction.isEmpty())
            guide += QStringLiteral("<br><b>运行前想一想</b> %1").arg(lesson_->prediction.toHtmlEscaped());
        if (reveal_->isChecked())
            guide += QStringLiteral("<br><b>对照结果</b> %1").arg(lesson_->expected.toHtmlEscaped());
    } else {
        guide = QStringLiteral("<b>原项目资料</b><br>%1").arg(lesson_->source.toHtmlEscaped());
    }
    QStringList practiceLinks;
    QStringList materialLinks;
    for (qsizetype index = 0; index < course_.lessons.size(); ++index) {
        const auto& other = course_.lessons.at(index);
        const bool next = std::any_of(lesson_->practiceTargets.cbegin(), lesson_->practiceTargets.cend(),
            [&other](const PracticeTarget& target) { return target.matches(other); });
        const bool previous = std::any_of(other.practiceTargets.cbegin(), other.practiceTargets.cend(),
            [this](const PracticeTarget& target) { return target.matches(*lesson_); });
        if (next || previous) {
            auto& links = other.runnable ? practiceLinks : materialLinks;
            links.append(QStringLiteral("<a style=\"color:#d1c5ea\" href=\"%1\">%2</a>")
                             .arg(index).arg(other.title.toHtmlEscaped()));
        }
    }
    if (!practiceLinks.isEmpty()) {
        guide += lesson_->practiceTargets.isEmpty() ? QStringLiteral("<br><b>回看引导</b> ")
                                                    : QStringLiteral("<br><b>接着做原题</b> ");
        guide += practiceLinks.join(QStringLiteral("　"));
    }
    if (!materialLinks.isEmpty())
        guide += QStringLiteral("<br><b>原项目实作说明</b> ") + materialLinks.join(QStringLiteral("　"));
    guide_->setText(guide);
}

int Workspace::adjacentLesson(int direction) const
{
    for (int index = current_ + direction; index >= 0 && index < course_.lessons.size(); index += direction) {
        if (course_.lessons.at(index).runnable && (chapters_ || !navigation_.at(index)->isHidden()))
            return index;
    }
    return -1;
}

void Workspace::moveLesson(int direction)
{
    const int target = adjacentLesson(direction);
    if (target >= 0)
        goToLesson(target);
}

bool Workspace::saveDraft()
{
    if (!lesson_ || !lesson_->runnable || !editor_->document()->isModified())
        return true;
    if (!writeText(practiceData(course_.id).filePath(lesson_->id + ".cpp"), editor_->toPlainText())) {
        status_->setText(QStringLiteral("无法保存本课代码。请复制你的改动后检查应用数据目录。"));
        return false;
    }
    editor_->document()->setModified(false);
    return true;
}

void Workspace::resetTrace()
{
    if (chapters_)
        status_->setStyleSheet({});
    playback_.stop();
    play_->setText(QStringLiteral("播放"));
    pending_.clear();
    runCode_.clear();
    activeTest_.clear();
    testObservations_.clear();
    frameLine_ = 0;
    frames_.clear();
    timeline_->clear();
    log_->clear();
    tabs_->setCurrentWidget(timeline_);
    values_->setRowCount(0);
    canvas_->clear();
    preview_ = {};
    picture_->clear();
    output_->setCurrentWidget(values_);
    frameTitle_->clear();
    const QSignalBlocker block(scrubber_);
    scrubber_->setRange(0, 0);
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
    scratch_ = std::make_unique<QTemporaryDir>(QDir(cache).filePath("run-XXXXXX"));
    if (!scratch_->isValid()) {
        finishRun(QStringLiteral("无法创建本次运行目录。"), false);
        return;
    }

    const QDir work(scratch_->path());
    const auto source = work.filePath("main.cpp");
    runCode_ = editor_->toPlainText();
    auto code = runCode_;
    code.replace(QStringLiteral("@NODE_VALUE@"), QString::number(input_->value()));
    if (!writeText(source, code)) {
        finishRun(QStringLiteral("无法写入临时练习源码。"), false);
        return;
    }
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
    env.insert("QT_PLUGIN_PATH", kit + "/plugins");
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
        "-DEXERCISE_EXTRA_SOURCES=" + lesson_->extraSources.join(';'),
        "-DEXERCISE_INCLUDE=" + lesson_->includes.join(';'),
        "-DQT_LEARNING_QT_PREFIX_OVERRIDE=" + kit};
    if (lesson_->googleTest)
        arguments << "-DEXERCISE_GTEST=ON";
    if (lesson_->sockets)
        arguments << "-DEXERCISE_SOCKETS=ON";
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
    status_->setText(QStringLiteral("正在配置本课…"));
    startProcess(Stage::Configure, QStringLiteral(LEARNING_CMAKE), arguments);
}

void Workspace::startProcess(Stage stage, const QString& program, const QStringList& args)
{
    stage_ = stage;
    log_->appendPlainText(program + " " + args.join(' '));
    updateControls();
    timeout_.start(stage == Stage::Run ? 15000 : 75000);
    process_.start(program, args);
}

void Workspace::finishProcess(int code, QProcess::ExitStatus processStatus)
{
    readOutput(true);
    if (course_.id == "io" && stage_ == Stage::Run && scratch_)
        collectFileOutputs();
    if (!cancellation_.isEmpty()) {
        finishRun(cancellation_, false);
        return;
    }
    if (processStatus != QProcess::NormalExit || code != 0) {
        const QString reason = stage_ == Stage::Configure ? QStringLiteral("配置失败")
            : stage_ == Stage::Build ? QStringLiteral("编译失败") : QStringLiteral("程序退出");
        finishRun(QStringLiteral("%1，退出码 %2。详情见「构建与运行」。").arg(reason).arg(code), false);
        return;
    }

    const QDir build(QDir(scratch_->path()).filePath("build"));
    if (stage_ == Stage::Configure) {
        status_->setText(QStringLiteral("正在编译本课…"));
        startProcess(Stage::Build, QStringLiteral(LEARNING_CMAKE),
                     {"--build", build.absolutePath(), "--config", "Debug", "--parallel", "2"});
    } else if (stage_ == Stage::Build) {
#ifdef Q_OS_WIN
        const auto executable = build.filePath("bin/Debug/exercise.exe");
#else
        const auto executable = build.filePath("bin/Debug/exercise");
#endif
        status_->setText(QStringLiteral("正在执行本课代码…"));
        QStringList arguments = lesson_->arguments;
        if (lesson_->googleTest)
            arguments << "--gtest_color=no" << "--gtest_output=xml:gtest-results.xml";
        if (fileArguments_)
            arguments += QProcess::splitCommand(fileArguments_->text());
        const auto inputFile = QDir(scratch_->path()).filePath("exercise-input.txt");
        if (QFileInfo::exists(inputFile))
            process_.setStandardInputFile(inputFile);
        startProcess(Stage::Run, executable, arguments);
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
    const QString summary = stage_ == Stage::Run && lesson_->googleTest && cancellation_.isEmpty()
        ? collectTestResults() : QString{};
    stage_ = Stage::Idle;
    timeout_.stop();
    status_->setText(summary.isEmpty() ? message : summary);
    if (chapters_) {
        const bool passed = success && std::none_of(frames_.cbegin(), frames_.cend(), [](const QJsonObject& frame) {
            return frame.value("failed").toBool();
        });
        status_->setStyleSheet(passed ? QStringLiteral("color: #b1f5ca;")
                                      : QStringLiteral("color: #ffb3bd;"));
    }
    log_->appendPlainText(message);
    if (!frames_.isEmpty()) {
        const auto failed = std::find_if(frames_.cbegin(), frames_.cend(), [](const QJsonObject& frame) {
            return frame.value("failed").toBool();
        });
        showFrame(failed == frames_.cend() ? 0 : static_cast<int>(failed - frames_.cbegin()));
    } else if (!success) {
        tabs_->setCurrentWidget(log_);
    } else {
        frameTitle_->setText(QStringLiteral("程序没有输出。可以添加观测点或打印语句。"));
    }
    scratch_.reset();
    updateControls();
}

void Workspace::collectFileOutputs()
{
    const QDir work(scratch_->path());
    QStringList paths;
    for (const auto& name : work.entryList(QDir::Files | QDir::NoSymLinks)) {
        if (name != "main.cpp" && name != "exercise-input.txt")
            paths.append(work.filePath(name));
    }
    QDirIterator outputs(work.filePath("sandbox"), QDir::Files | QDir::NoSymLinks,
                         QDirIterator::Subdirectories);
    while (outputs.hasNext() && paths.size() < 100)
        paths.append(outputs.next());

    for (const auto& path : paths) {
        QFile file(path);
        if (!file.open(QIODevice::ReadOnly))
            continue;
        const auto bytes = file.read(2048);
        QStringDecoder decoder(QStringDecoder::Utf8);
        const QString text = decoder(bytes);
        const QString preview = bytes.contains('\0') || decoder.hasError()
            ? QString::fromLatin1(bytes.left(64).toHex(' ')) : text;
        addFrame({{"kind", "values"}, {"message", QStringLiteral("运行后留下的文件")},
            {"rows", QJsonArray{
                QJsonArray{QStringLiteral("相对路径"), work.relativeFilePath(path)},
                QJsonArray{QStringLiteral("字节数"), QString::number(file.size())},
                QJsonArray{QStringLiteral("内容预览"), preview},
            }}});
    }
}

QString Workspace::collectTestResults()
{
    QFile report(QDir(scratch_->path()).filePath("gtest-results.xml"));
    if (!report.open(QIODevice::ReadOnly))
        return {};

    QXmlStreamReader xml(&report);
    QList<QJsonObject> cases;
    int passed = 0;
    int failed = 0;
    int skipped = 0;
    while (!xml.atEnd()) {
        if (xml.readNext() != QXmlStreamReader::StartElement || xml.name() != u"testcase")
            continue;
        const auto attributes = xml.attributes();
        const QString name = attributes.value(u"classname").toString() + QLatin1Char('.')
            + attributes.value(u"name").toString();
        const QString parameter = attributes.value(u"value_param").toString();
        if (attributes.value(u"status") == u"notrun")
            continue;
        QStringList diagnostics;
        bool wasSkipped = false;
        while (xml.readNextStartElement()) {
            if (xml.name() == u"failure" || xml.name() == u"error") {
                const QString detail = xml.attributes().value(u"message").toString();
                const auto body = xml.readElementText(QXmlStreamReader::IncludeChildElements).trimmed();
                diagnostics.append(body.isEmpty() ? detail : body);
            } else if (xml.name() == u"skipped") {
                wasSkipped = true;
                xml.skipCurrentElement();
            } else {
                xml.skipCurrentElement();
            }
        }
        const bool didFail = !diagnostics.isEmpty();
        const auto state = didFail ? QStringLiteral("失败")
            : wasSkipped ? QStringLiteral("跳过") : QStringLiteral("通过");
        failed += didFail;
        skipped += wasSkipped && !didFail;
        passed += !wasSkipped && !didFail;
        const auto observation = testObservations_.value(name);
        QJsonArray rows{QJsonArray{QStringLiteral("测试名"), name},
                        QJsonArray{QStringLiteral("结果"), state}};
        if (!parameter.isEmpty())
            rows.append(QJsonArray{QStringLiteral("输入参数"), parameter});
        for (const auto& row : observation.value("rows").toArray())
            rows.append(row);
        for (const auto& detail : diagnostics)
            rows.append(QJsonArray{QStringLiteral("断言报告"), detail});
        cases.append({{"kind", "test"}, {"message", state + QStringLiteral(" · ") + name},
                      {"rows", rows}, {"failed", didFail}, {"line", observation.value("line")}});
    }
    if (xml.hasError()) {
        log_->appendPlainText(QStringLiteral("无法读取 GoogleTest 报告，详见原始输出。"));
        return {};
    }
    for (const auto& testCase : cases)
        addFrame(testCase);
    if (cases.isEmpty())
        return QStringLiteral("没有运行任何测试。添加 TEST、TEST_F 或已实例化的 TEST_P 后再运行。");
    return QStringLiteral("%1 个用例 · 通过 %2 · 失败 %3 · 跳过 %4")
        .arg(cases.size()).arg(passed).arg(failed).arg(skipped);
}

void Workspace::readOutput(bool flush)
{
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
                if (lesson_->googleTest && !activeTest_.isEmpty())
                    testObservations_.insert(activeTest_, document.object());
                else
                    addFrame(document.object());
                continue;
            }
        }
        if (lesson_ && lesson_->googleTest) {
            const auto text = decodeLog(line);
            if (line.startsWith("[ RUN      ]"))
                activeTest_ = text.mid(12).trimmed();
            else if (line.startsWith("[       OK ]") || line.startsWith("[  FAILED  ]")
                     || line.startsWith("[  SKIPPED ]"))
                activeTest_.clear();
            log_->appendPlainText(text);
        } else {
            addFrame({{"kind", "stdout"}, {"message", QStringLiteral("程序输出")},
                       {"rows", QJsonArray{QJsonArray{QStringLiteral("这一行"), decodeLog(line)}}}});
        }
    }
}

void Workspace::addFrame(const QJsonObject& frame)
{
    if (frames_.size() == frameLimit)
        return;
    frames_.append(frame);
    if (frames_.size() == frameLimit)
        log_->appendPlainText(QStringLiteral("已达到 %1 帧上限，后续帧已省略。").arg(frameLimit));
    QString label = frame.value("message").toString();
    if (frame.value("kind").toString() == "stdout")
        label = frame.value("rows").toArray().at(0).toArray().at(1).toString();
    timeline_->addItem(QStringLiteral("%1  %2").arg(frames_.size()).arg(label.left(120)));
    const QSignalBlocker block(scrubber_);
    scrubber_->setMaximum(static_cast<int>(frames_.size() - 1));
}

void Workspace::showFrame(int index)
{
    if (index < 0 || index >= frames_.size())
        return;
    const auto& frame = frames_.at(index);
    const QSignalBlocker timelineBlock(timeline_);
    const QSignalBlocker scrubberBlock(scrubber_);
    timeline_->setCurrentRow(index);
    timeline_->scrollToItem(timeline_->item(index), QAbstractItemView::EnsureVisible);
    scrubber_->setValue(index);
    frameLine_ = frame.value("line").toInt();
    frameTitle_->setText(QStringLiteral("%1 / %2 · %3")
        .arg(index + 1).arg(frames_.size()).arg(frame.value("message").toString()));
    if (frame.value("kind").toString() == "picture") {
        const auto bytes = QByteArray::fromBase64(frame.value("png").toString().toLatin1());
        if (preview_.loadFromData(bytes, "PNG")) {
            output_->setCurrentWidget(picture_);
            picture_->setPixmap(preview_.scaled(picture_->size(), Qt::KeepAspectRatio, Qt::SmoothTransformation));
        } else {
            preview_ = {};
            picture_->setText(QStringLiteral("无法读取这一帧的控件预览。"));
            output_->setCurrentWidget(picture_);
        }
    } else if (frame.contains("rows")) {
        const auto rows = frame.value("rows").toArray();
        QHash<QString, QString> previous;
        if (values_->columnCount() == 3 && index > 0) {
            for (const auto& row : frames_.at(index - 1).value("rows").toArray()) {
                const auto pair = row.toArray();
                previous.insert(pair.at(0).toString(), pair.at(1).toString());
            }
        }
        values_->setRowCount(static_cast<int>(rows.size()));
        for (qsizetype index = 0; index < rows.size(); ++index) {
            const auto pair = rows.at(index).toArray();
            const auto key = pair.at(0).toString();
            const auto value = pair.at(1).toString();
            auto* current = new QTableWidgetItem(value);
            if (chapters_)
                current->setForeground(QColor("#a6e4ff"));
            values_->setItem(static_cast<int>(index), 0, new QTableWidgetItem(key));
            values_->setItem(static_cast<int>(index), 1, current);
            if (values_->columnCount() == 3) {
                const auto old = previous.constFind(key);
                auto* earlier = new QTableWidgetItem(old == previous.cend() ? QStringLiteral("—") : old.value());
                values_->setItem(static_cast<int>(index), 2, earlier);
                if (chapters_)
                    earlier->setForeground(QColor("#aabbd2"));
                if (old != previous.cend() && old.value() != value) {
                    current->setBackground(QColor(chapters_ ? "#244638" : "#405742"));
                    if (chapters_)
                        current->setForeground(QColor("#b1f5ca"));
                }
            }
        }
        values_->resizeRowsToContents();
        output_->setCurrentWidget(values_);
    } else {
        canvas_->setFrame(frame);
        output_->setCurrentWidget(canvas_);
    }
    updateControls();
}

bool Workspace::eventFilter(QObject* watched, QEvent* event)
{
    if (watched == picture_ && event->type() == QEvent::Resize && !preview_.isNull()) {
        picture_->setPixmap(preview_.scaled(picture_->size(), Qt::KeepAspectRatio, Qt::SmoothTransformation));
    }
    return QMainWindow::eventFilter(watched, event);
}

void Workspace::updateControls()
{
    const bool idle = stage_ == Stage::Idle;
    const bool editable = lesson_ && lesson_->runnable;
    if (chapters_) {
        chapters_->setEnabled(idle && chapters_->count() > 0);
        lessons_->setEnabled(idle && lessons_->count() > 0);
    } else {
        tree_->setEnabled(idle);
    }
    previous_->setEnabled(idle && adjacentLesson(-1) >= 0);
    next_->setEnabled(idle && adjacentLesson(1) >= 0);
    run_->setEnabled(idle && editable);
    stop_->setEnabled(!idle);
    editor_->setReadOnly(!idle);
    input_->setVisible(editable && !editor_->document()->find("@NODE_VALUE@").isNull());
    input_->setEnabled(idle);
    if (fileInput_) {
        fileInput_->setVisible(editable);
        fileInput_->setEnabled(idle);
        fileArguments_->setVisible(editable);
        fileArguments_->setEnabled(idle);
    }
    findChild<QPushButton*>("resetDraft")->setEnabled(idle && editable);
    back_->setEnabled(idle && timeline_->currentRow() > 0);
    step_->setEnabled(idle && timeline_->currentRow() >= 0 && timeline_->currentRow() + 1 < frames_.size());
    play_->setVisible(course_.id != "gtest");
    play_->setEnabled(idle && frames_.size() > 1);
    sourceLine_->setEnabled(idle && frameLine_ > 0 && editor_->toPlainText() == runCode_);
    scrubber_->setEnabled(idle && frames_.size() > 1);
}
