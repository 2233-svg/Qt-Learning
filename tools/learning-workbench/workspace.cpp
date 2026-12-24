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
    resize(1420, 880);
    setMinimumSize(1000, 660);

    auto* root = new QWidget;
    auto* layout = new QVBoxLayout(root);
    auto* toolbar = new QHBoxLayout;
    previous_ = new QPushButton(QStringLiteral("上一课"));
    next_ = new QPushButton(QStringLiteral("下一课"));
    heading_ = new QLabel;
    heading_->setTextFormat(Qt::PlainText);
    heading_->setObjectName("lessonTitle");
    input_ = new QSpinBox;
    input_->setRange(-999, 999);
    input_->setValue(5);
    input_->setPrefix(QStringLiteral("输入 "));
    input_->setAccessibleName(QStringLiteral("练习输入值"));
    run_ = new QPushButton(QStringLiteral("编译并运行"));
    run_->setObjectName("runLesson");
    stop_ = new QPushButton(QStringLiteral("停止"));
    toolbar->addWidget(previous_);
    toolbar->addWidget(next_);
    toolbar->addWidget(heading_, 1);
    toolbar->addWidget(input_);
    toolbar->addWidget(run_);
    toolbar->addWidget(stop_);
    layout->addLayout(toolbar);

    auto* view = new QSplitter;
    tree_ = new QTreeWidget;
    tree_->setObjectName("courseTree");
    tree_->setHeaderLabel(course_.title);
    tree_->setMinimumWidth(200);
    view->addWidget(tree_);

    auto* code = new QWidget;
    auto* codeLayout = new QVBoxLayout(code);
    codeLayout->setContentsMargins(7, 0, 7, 0);
    guide_ = new QLabel;
    guide_->setObjectName("lessonGuide");
    guide_->setWordWrap(true);
    guide_->setTextFormat(Qt::RichText);
    sourcePanel_ = new QStackedWidget;
    editor_ = new CodeEditor;
    editor_->setPlaceholderText(QStringLiteral("在这里修改本课源码。Ctrl+空格可打开代码补全。"));
    reader_ = new QTextBrowser;
    reader_->setOpenLinks(false);
    sourcePanel_->addWidget(editor_);
    sourcePanel_->addWidget(reader_);
    auto* reset = new QPushButton(QStringLiteral("重置本课代码"));
    reset->setObjectName("resetDraft");
    codeLayout->addWidget(guide_);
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
    codeLayout->addWidget(reset, 0, Qt::AlignLeft);
    view->addWidget(code);

    auto* feedback = new QWidget;
    auto* feedbackLayout = new QVBoxLayout(feedback);
    feedbackLayout->setContentsMargins(7, 0, 0, 0);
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
    step_ = new QPushButton(QStringLiteral("单步"));
    play_ = new QPushButton(QStringLiteral("播放"));
    scrubber_ = new QSlider(Qt::Horizontal);
    scrubber_->setAccessibleName(QStringLiteral("执行时间线"));
    timelineControls->addWidget(step_);
    timelineControls->addWidget(play_);
    timelineControls->addWidget(scrubber_, 1);
    feedbackLayout->addLayout(timelineControls);

    auto* tabs = new QTabWidget;
    timeline_ = new QListWidget;
    timeline_->setObjectName("runTimeline");
    log_ = new QPlainTextEdit;
    log_->setObjectName("runLog");
    log_->setReadOnly(true);
    log_->setMaximumBlockCount(1000);
    tabs->addTab(timeline_, course_.view.value(0, QStringLiteral("执行步骤")));
    tabs->addTab(log_, QStringLiteral("构建与运行"));
    tabs->setMinimumHeight(145);
    if (course_.view.value(3) == "timeline") {
        feedbackLayout->insertWidget(2, tabs, 1);
        feedbackLayout->addWidget(output_, 1);
    } else {
        feedbackLayout->insertWidget(2, output_, 1);
        feedbackLayout->addWidget(tabs);
    }
    view->addWidget(feedback);

    view->setStretchFactor(1, 1);
    view->setStretchFactor(2, 1);
    view->setSizes(course_.view.value(3) == "inspect"
        ? QList<int>{215, 720, 465} : QList<int>{230, 570, 600});
    layout->addWidget(view, 1);
    setCentralWidget(root);

    setStyleSheet(QStringLiteral(R"css(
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
    )css"));

#ifdef Q_OS_WIN
    process_.setCreateProcessArgumentsModifier([](QProcess::CreateProcessArguments* args) {
        args->flags |= CREATE_NO_WINDOW;
    });
#endif

    connect(tree_, &QTreeWidget::currentItemChanged, this, [this](QTreeWidgetItem* item) { select(item); });
    connect(previous_, &QPushButton::clicked, this, [this] { moveLesson(-1); });
    connect(next_, &QPushButton::clicked, this, [this] { moveLesson(1); });
    connect(run_, &QPushButton::clicked, this, &Workspace::startRun);
    connect(reset, &QPushButton::clicked, this, [this] {
        if (!lesson_ || !lesson_->runnable)
            return;
        editor_->setPlainText(lessonSource(*lesson_));
        editor_->document()->setModified(true);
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
    if (navigation_.isEmpty()) {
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
        tree_->setCurrentItem(navigation_.at(index));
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
        if (!lesson.runnable)
            item->setForeground(0, QColor("#afaebc"));
        navigation_.append(item);
    }
}

void Workspace::select(QTreeWidgetItem* item)
{
    if (!item || !item->data(0, Qt::UserRole).isValid())
        return;
    if (!saveDraft()) {
        const QSignalBlocker block(tree_);
        tree_->setCurrentItem(navigation_.at(current_));
        return;
    }

    current_ = item->data(0, Qt::UserRole).toInt();
    lesson_ = &course_.lessons.at(current_);
    item->parent()->setExpanded(true);
    tree_->scrollToItem(item);
    heading_->setText(lesson_->title);
    if (fileInput_) {
        fileInput_->clear();
        fileArguments_->clear();
    }
    resetTrace();
    QString source = lessonSource(*lesson_);

    if (lesson_->runnable) {
        QFile saved(practiceData(course_.id).filePath(lesson_->id + ".cpp"));
        if (saved.open(QIODevice::ReadOnly))
            source = QString::fromUtf8(saved.readAll());
        const bool guided = lesson_->source.contains("/workbench/lessons/");
        editor_->setTraceCompletionsEnabled(guided);
        editor_->addCompletionNamespace(QStringLiteral("lesson"), guided
            ? QStringList{"step", "number", "yes", "plot", "widget"} : QStringList{});
        editor_->addCompletionNamespace(QStringLiteral("testing"), lesson_->googleTest
            ? QStringList{"Test", "TestWithParam", "Values", "ValuesIn", "InitGoogleTest"} : QStringList{});
        editor_->setExtraCompletionWords(lesson_->googleTest ? QStringList{
            "TEST", "TEST_F", "TEST_P", "INSTANTIATE_TEST_SUITE_P", "EXPECT_EQ", "EXPECT_NE",
            "EXPECT_TRUE", "EXPECT_FALSE", "EXPECT_NEAR", "EXPECT_THROW", "EXPECT_NO_THROW",
            "ASSERT_EQ", "ASSERT_NE", "ASSERT_TRUE", "SCOPED_TRACE"} : QStringList{});
        editor_->setPlainText(source);
        sourcePanel_->setCurrentWidget(editor_);
        guide_->setText(QStringLiteral("<b>目标</b> %1<br><b>动手</b> %2<br><b>观察</b> %3")
            .arg(lesson_->goal.toHtmlEscaped(), lesson_->exercise.toHtmlEscaped(), lesson_->expected.toHtmlEscaped()));
        status_->setText(QStringLiteral("修改代码后编译运行，再从第一帧开始单步查看。"));
    } else {
        if (lesson_->source.endsWith(".md"))
            reader_->setMarkdown(source);
        else
            reader_->setPlainText(source);
        sourcePanel_->setCurrentWidget(reader_);
        guide_->setText(QStringLiteral("<b>原项目资料</b><br>%1").arg(lesson_->source.toHtmlEscaped()));
        status_->setText(QStringLiteral("此处可查看原资料。相应的原项目构建、原生汇编和图形实验步骤见课程说明。"));
    }

    updateControls();
}

void Workspace::moveLesson(int direction)
{
    const int target = current_ + direction;
    if (target >= 0 && target < navigation_.size())
        tree_->setCurrentItem(navigation_.at(target));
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
    playback_.stop();
    play_->setText(QStringLiteral("播放"));
    pending_.clear();
    frames_.clear();
    timeline_->clear();
    log_->clear();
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
    auto code = editor_->toPlainText();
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
        if (fileArguments_)
            arguments += QProcess::splitCommand(fileArguments_->text());
        const auto inputFile = QDir(scratch_->path()).filePath("exercise-input.txt");
        if (QFileInfo::exists(inputFile))
            process_.setStandardInputFile(inputFile);
        startProcess(Stage::Run, executable, arguments);
    } else {
        finishRun(QStringLiteral("运行完成，捕获 %1 步。").arg(frames_.size()), true);
    }
}

void Workspace::finishRun(const QString& message, bool success)
{
    stage_ = Stage::Idle;
    timeout_.stop();
    status_->setText(message);
    log_->appendPlainText(message);
    if (!frames_.isEmpty())
        showFrame(0);
    else if (success)
        frameTitle_->setText(QStringLiteral("程序没有输出。可以添加观测点或打印语句。"));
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
                addFrame(document.object());
                continue;
            }
        }
        if (lesson_ && lesson_->googleTest) {
            const auto text = decodeLog(line);
            const bool started = line.startsWith("[ RUN      ]");
            const bool failure = line.startsWith("[  FAILED  ]");
            const bool passed = line.startsWith("[       OK ]");
            if (started || failure || passed) {
                const auto state = failure ? QStringLiteral("失败")
                    : passed ? QStringLiteral("通过") : QStringLiteral("运行中");
                const auto testName = text.mid(text.indexOf(QLatin1Char(']')) + 1)
                                          .trimmed().section(QLatin1Char('('), 0, 0).trimmed();
                addFrame({{"kind", "test"},
                          {"message", testName + QStringLiteral(" · ") + state},
                          {"rows", QJsonArray{QJsonArray{QStringLiteral("测试名"), testName},
                                              QJsonArray{QStringLiteral("结果"), state}}}});
            } else {
                log_->appendPlainText(text);
            }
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
    scrubber_->setValue(index);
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
        values_->setRowCount(static_cast<int>(rows.size()));
        for (qsizetype index = 0; index < rows.size(); ++index) {
            const auto pair = rows.at(index).toArray();
            for (int column = 0; column < 2; ++column)
                values_->setItem(static_cast<int>(index), column,
                                 new QTableWidgetItem(pair.at(column).toString()));
        }
        values_->resizeRowsToContents();
        output_->setCurrentWidget(values_);
    } else {
        canvas_->setFrame(frame);
        output_->setCurrentWidget(canvas_);
    }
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
    tree_->setEnabled(idle);
    previous_->setEnabled(idle && current_ > 0);
    next_->setEnabled(idle && current_ >= 0 && current_ + 1 < navigation_.size());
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
    step_->setEnabled(idle && !frames_.isEmpty());
    play_->setEnabled(idle && frames_.size() > 1);
    scrubber_->setEnabled(idle && frames_.size() > 1);
}
