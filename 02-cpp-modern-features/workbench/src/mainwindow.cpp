#include "mainwindow.hpp"
#include "code_editor.hpp"
#include "feature_canvas.hpp"
#include "feature_chapters.hpp"
#include "feature_guidance.hpp"
#include "scenario_context.hpp"

static_assert(featureGuidance.size() == scenarios.size());
static_assert([] {
    for (std::size_t index = 0; index < scenarios.size(); ++index)
        if (featureGuidance[index].id != scenarios[index].id)
            return false;
    return true;
}(), "Each scenario needs its own prediction and contrast experiment");

#include <QCheckBox>
#include <QCloseEvent>
#include <QComboBox>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QFrame>
#include <QHBoxLayout>
#include <QIcon>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QLabel>
#include <QKeySequence>
#include <QMessageBox>
#include <QPainter>
#include <QPlainTextEdit>
#include <QProcessEnvironment>
#include <QPushButton>
#include <QRegularExpression>
#include <QSaveFile>
#include <QScrollArea>
#include <QScrollBar>
#include <QSignalBlocker>
#include <QSplitter>
#include <QStandardPaths>
#include <QStatusBar>
#include <QStyle>
#include <QTabWidget>
#include <QTextCursor>
#include <QTextDocument>
#include <QVBoxLayout>
#include <QVersionNumber>
#ifdef Q_OS_WIN
#include <qt_windows.h>
#endif

#include <algorithm>
#include <ranges>
#include <string_view>

#ifndef FEATURE_SOURCE_ROOT
#define FEATURE_SOURCE_ROOT "."
#endif
#ifndef FEATURE_CMAKE_COMMAND
#define FEATURE_CMAKE_COMMAND "cmake"
#endif
#ifndef FEATURE_CXX_COMPILER
#define FEATURE_CXX_COMPILER ""
#endif
#ifndef FEATURE_GENERATOR
#define FEATURE_GENERATOR ""
#endif
#ifndef FEATURE_GENERATOR_PLATFORM
#define FEATURE_GENERATOR_PLATFORM ""
#endif
#ifndef FEATURE_GENERATOR_TOOLSET
#define FEATURE_GENERATOR_TOOLSET ""
#endif
#ifndef FEATURE_MAKE_PROGRAM
#define FEATURE_MAKE_PROGRAM ""
#endif

namespace {
QIcon runIcon()
{
    QPixmap pixmap(32, 32);
    pixmap.setDevicePixelRatio(2);
    pixmap.fill(Qt::transparent);
    QPainter painter(&pixmap);
    painter.setRenderHint(QPainter::Antialiasing);
    painter.setPen(Qt::NoPen);
    painter.setBrush(QColor("#89d185"));
    painter.drawPolygon(QPolygonF{QPointF(4, 2), QPointF(4, 14), QPointF(14, 8)});
    painter.end();
    return QIcon(pixmap);
}

QLabel* feedbackLabel(const QString& text, const char* name)
{
    auto* label = new QLabel(text);
    label->setObjectName(QString::fromLatin1(name));
    label->setTextFormat(Qt::PlainText);
    label->setWordWrap(true);
    label->setTextInteractionFlags(Qt::TextSelectableByMouse);
    auto policy = label->sizePolicy();
    policy.setHorizontalPolicy(QSizePolicy::Ignored);
    label->setSizePolicy(policy);
    return label;
}

QScrollArea* cardFeed(QVBoxLayout*& cards, const char* name)
{
    auto* scroll = new QScrollArea;
    scroll->setObjectName(QString::fromLatin1(name));
    scroll->setFrameShape(QFrame::NoFrame);
    scroll->setWidgetResizable(true);
    scroll->setHorizontalScrollBarPolicy(Qt::ScrollBarAlwaysOff);

    auto* content = new QWidget;
    content->setObjectName(QStringLiteral("cardFeed"));
    cards = new QVBoxLayout(content);
    cards->setContentsMargins(12, 10, 12, 12);
    cards->setSpacing(8);
    cards->setAlignment(Qt::AlignTop);
    cards->setSizeConstraint(QLayout::SetMinAndMaxSize);
    scroll->setWidget(content);
    return scroll;
}

void clearCards(QVBoxLayout* feed)
{
    while (auto* item = feed->takeAt(0)) {
        delete item->widget();
        delete item;
    }
}

QVBoxLayout* addCard(QVBoxLayout* feed, const char* tone)
{
    auto* card = new QWidget;
    card->setObjectName(QStringLiteral("feedbackCard"));
    card->setProperty("tone", QString::fromLatin1(tone));
    auto* layout = new QVBoxLayout(card);
    layout->setContentsMargins(12, 8, 12, 8);
    layout->setSpacing(4);
    feed->addWidget(card);
    return layout;
}

void addCardHeading(QVBoxLayout* card, const QString& title, const QString& tag = {})
{
    auto* heading = new QHBoxLayout;
    heading->addWidget(feedbackLabel(title, "cardHeading"), 1);
    if (!tag.isEmpty()) {
        auto* badge = new QLabel(tag);
        badge->setObjectName(QStringLiteral("cardTag"));
        heading->addWidget(badge, 0, Qt::AlignTop);
    }
    card->addLayout(heading);
}

QString fromUtf8(std::string_view text)
{
    return QString::fromUtf8(text.data(), static_cast<qsizetype>(text.size()));
}

struct RunOutput {
    QList<QPair<QString, QString>> values;
    std::vector<StudyTask> tasks;
    std::optional<bool> checkPassed;
};

RunOutput collectRunOutput(QStringView output, bool application)
{
    RunOutput collected;
    for (auto line : output.split(QLatin1Char('\n'))) {
        if (line.endsWith(QLatin1Char('\r')))
            line.chop(1);
        if (application && line.startsWith(QStringLiteral("TASK\t"))) {
            const auto fields = line.split(QLatin1Char('\t'));
            if (fields.size() == 7) {
                collected.tasks.push_back({fields[1].toInt(), fields[2].toString().toStdString(),
                    fields[6].toString().toStdString(), fields[3].toInt(), fields[4].toInt(),
                    fields[5] == QStringLiteral("done")});
            }
        } else if (application && line.startsWith(QStringLiteral("CHECK\t"))) {
            const auto check = line.sliced(6).trimmed();
            collected.checkPassed = check == QStringLiteral("PASS");
            collected.values.append({QStringLiteral("检查"), check.toString()});
        } else if (application && line.startsWith(QStringLiteral("RESULT\t"))) {
            for (auto field : line.sliced(7).split(QLatin1Char(';'), Qt::SkipEmptyParts)) {
                field = field.trimmed();
                const auto equals = field.indexOf(QLatin1Char('='));
                const auto separator = equals >= 0 ? equals : field.indexOf(QLatin1Char(':'));
                if (separator > 0) {
                    collected.values.append({field.first(separator).trimmed().toString(),
                                             field.sliced(separator + 1).trimmed().toString()});
                } else if (!field.isEmpty()) {
                    collected.values.append({QStringLiteral("结果"), field.toString()});
                }
            }
        } else if (!line.trimmed().isEmpty()) {
            const auto separator = application ? -1 : line.indexOf(QStringLiteral(": "));
            if (separator > 0) {
                collected.values.append({line.first(separator).trimmed().toString(),
                                         line.sliced(separator + 2).trimmed().toString()});
            } else {
                collected.values.append({QStringLiteral("输出"), line.trimmed().toString()});
            }
        }
    }
    return collected;
}

QString lessonId(const Scenario& scenario)
{
    return fromUtf8(scenario.id);
}

QString exampleDirectory(const Scenario& scenario)
{
    const QString id = lessonId(scenario);
    const QDir standardDirectory(QDir(QStringLiteral(FEATURE_SOURCE_ROOT)).filePath(
        QStringLiteral("cpp") + id.section(QLatin1Char('.'), 0, 0)));
    const QStringList matches = standardDirectory.entryList(
        {id.section(QLatin1Char('.'), 1, 1) + QStringLiteral("_*")}, QDir::Dirs);
    return matches.size() == 1 ? standardDirectory.filePath(matches.constFirst()) : QString{};
}

QString exerciseExtension(const Scenario& scenario)
{
    return scenario.module ? QStringLiteral(".ixx") : QStringLiteral(".cpp");
}

QString resultExecutable(const QString& buildRoot)
{
#ifdef _WIN32
    return QDir(buildRoot).filePath(QStringLiteral("bin/feature_runner.exe"));
#else
    return QDir(buildRoot).filePath(QStringLiteral("bin/feature_runner"));
#endif
}

QString cachedCMakeValue(const QString& cachePath, const QString& key)
{
    QFile cache(cachePath);
    if (!cache.open(QIODevice::ReadOnly | QIODevice::Text))
        return {};

    const QByteArray prefix = (key + QStringLiteral(":INTERNAL=")).toUtf8();
    while (!cache.atEnd()) {
        const QByteArray line = cache.readLine().trimmed();
        if (line.startsWith(prefix))
            return QString::fromUtf8(line.mid(prefix.size()));
    }
    return {};
}

bool prepareBuildDirectory(const QString& buildRoot,
                           const QString& generator,
                           const QString& platform,
                           const QString& toolset)
{
    const QString cachePath = QDir(buildRoot).filePath(QStringLiteral("CMakeCache.txt"));
    if (!QFile::exists(cachePath) || generator.isEmpty())
        return true;

    const QString cachedGenerator = cachedCMakeValue(cachePath, QStringLiteral("CMAKE_GENERATOR"));
    const QString cachedPlatform = cachedCMakeValue(cachePath, QStringLiteral("CMAKE_GENERATOR_PLATFORM"));
    const QString cachedToolset = cachedCMakeValue(cachePath, QStringLiteral("CMAKE_GENERATOR_TOOLSET"));
    const bool generatorChanged = cachedGenerator != generator;
    const bool platformChanged = !platform.isEmpty() && cachedPlatform != platform;
    const bool toolsetChanged = !toolset.isEmpty() && cachedToolset != toolset;
    if (!generatorChanged && !platformChanged && !toolsetChanged)
        return true;

    return QDir(buildRoot).removeRecursively() && QDir().mkpath(buildRoot);
}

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
    if (!configured.isEmpty()
        && QDir(includeRoot.filePath(configured)).exists()) {
        return configured;
    }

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

    const QDir sdk(QDir(sdkRoot).filePath(QStringLiteral(".")));
    const QString sdkInclude = sdk.filePath(QStringLiteral("Include/%1").arg(sdkVersion));
    const QString sdkLibrary = sdk.filePath(QStringLiteral("Lib/%1").arg(sdkVersion));
    const QString sdkBin = sdk.filePath(QStringLiteral("bin/%1/x64").arg(sdkVersion));
    const QStringList includePaths{
        msvcInclude,
        QDir(sdkInclude).filePath(QStringLiteral("ucrt")),
        QDir(sdkInclude).filePath(QStringLiteral("shared")),
        QDir(sdkInclude).filePath(QStringLiteral("um")),
        QDir(sdkInclude).filePath(QStringLiteral("winrt"))
    };
    const QStringList libraryPaths{
        msvcLibrary,
        QDir(sdkLibrary).filePath(QStringLiteral("ucrt/x64")),
        QDir(sdkLibrary).filePath(QStringLiteral("um/x64"))
    };
    prependEnvironmentPaths(result.environment, QStringLiteral("PATH"),
                            {QFileInfo(compiler).absolutePath(), sdkBin});
    prependEnvironmentPaths(result.environment, QStringLiteral("INCLUDE"), includePaths);
    prependEnvironmentPaths(result.environment, QStringLiteral("LIB"), libraryPaths);

    const QString rc = QDir(sdkBin).filePath(QStringLiteral("rc.exe"));
    const QString mt = QDir(sdkBin).filePath(QStringLiteral("mt.exe"));
    if (QFile::exists(rc))
        result.resourceCompiler = rc;
    if (QFile::exists(mt))
        result.manifestTool = mt;
    return result;
}

QString runnerCmake(int standard, const QString& moduleSource)
{
    QString text = QStringLiteral(R"cmake(
cmake_minimum_required(VERSION 3.28)
project(ScenarioRunner LANGUAGES CXX)
find_package(Threads REQUIRED)
set(CMAKE_CXX_STANDARD %1)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
foreach(configuration DEBUG RELEASE RELWITHDEBINFO MINSIZEREL)
    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_${configuration} "${CMAKE_BINARY_DIR}/bin")
endforeach()

add_executable(feature_runner main.cpp)
if(DEFINED ARTICLE_EXAMPLE_DIR)
    target_include_directories(feature_runner PRIVATE "${ARTICLE_EXAMPLE_DIR}")
    if(EXISTS "${ARTICLE_EXAMPLE_DIR}/config.cpp")
        target_sources(feature_runner PRIVATE "${ARTICLE_EXAMPLE_DIR}/config.cpp")
        set_property(SOURCE main.cpp APPEND PROPERTY OBJECT_DEPENDS
            "${ARTICLE_EXAMPLE_DIR}/config.hpp")
    endif()
    if(EXISTS "${ARTICLE_EXAMPLE_DIR}/generator.hpp")
        set_property(SOURCE main.cpp APPEND PROPERTY OBJECT_DEPENDS
            "${ARTICLE_EXAMPLE_DIR}/generator.hpp")
    endif()
endif()
if(DEFINED LESSON_INCLUDE_DIR)
    target_include_directories(feature_runner PRIVATE "${LESSON_INCLUDE_DIR}")
endif()
target_link_libraries(feature_runner PRIVATE Threads::Threads)
if(MSVC)
    target_compile_options(feature_runner PRIVATE /W4 /permissive- /utf-8 /Zc:__cplusplus)
else()
    target_compile_options(feature_runner PRIVATE -Wall -Wextra -Wpedantic)
endif()
)cmake").arg(standard);

    if (!moduleSource.isEmpty()) {
        text += QStringLiteral(R"cmake(
target_sources(feature_runner PRIVATE
    FILE_SET CXX_MODULES FILES "%1")
)cmake").arg(moduleSource);
    }
    return text;
}
}

WorkbenchWindow::WorkbenchWindow(QWidget* parent)
    : QMainWindow(parent)
{
    setWindowTitle(QStringLiteral("现代 C++ 场景训练台"));
    resize(1480, 920);
    setMinimumSize(960, 610);

    buildInterface();
    loadProgress();

#ifdef Q_OS_WIN
    process_.setCreateProcessArgumentsModifier([](QProcess::CreateProcessArguments* args) {
        args->flags |= CREATE_NO_WINDOW;
    });
#endif
    connect(&process_, &QProcess::readyReadStandardOutput,
            this, &WorkbenchWindow::readStandardOutput);
    connect(&process_, &QProcess::readyReadStandardError, this, [this] {
        appendOutput(QString::fromUtf8(process_.readAllStandardError()));
    });
    connect(&process_, &QProcess::finished, this,
            [this](int exitCode, QProcess::ExitStatus status) {
                handleProcessFinished(exitCode, status);
            });
    connect(&process_, &QProcess::errorOccurred, this,
            [this](QProcess::ProcessError error) {
                if (error == QProcess::FailedToStart && busy_) {
                    appendOutput(QStringLiteral("无法启动构建工具：%1\n")
                                     .arg(process_.errorString()));
                    finishRun(-1, false);
                }
            });

    selectLesson(0, 0);
}

WorkbenchWindow::~WorkbenchWindow() = default;

void WorkbenchWindow::buildInterface()
{
    auto* central = new QWidget(this);
    central->setObjectName(QStringLiteral("workbench"));
    auto* layout = new QVBoxLayout(central);
    layout->setContentsMargins(16, 14, 16, 10);
    layout->setSpacing(12);

    auto* navigation = new QHBoxLayout;
    navigation->setSpacing(8);
    auto* chapterLabel = new QLabel(QStringLiteral("章节"));
    auto* lessonLabel = new QLabel(QStringLiteral("小节"));
    chapterLabel->setObjectName(QStringLiteral("fieldLabel"));
    lessonLabel->setObjectName(QStringLiteral("fieldLabel"));
    chapterPicker_ = new QComboBox;
    chapterPicker_->setObjectName(QStringLiteral("chapterPicker"));
    chapterPicker_->setAccessibleName(chapterLabel->text());
    chapterPicker_->setMinimumContentsLength(16);
    for (const auto& chapter : featureChapters)
        chapterPicker_->addItem(fromUtf8(chapter.title));
    lessonPicker_ = new QComboBox;
    lessonPicker_->setObjectName(QStringLiteral("lessonPicker"));
    lessonPicker_->setAccessibleName(lessonLabel->text());
    lessonPicker_->setSizeAdjustPolicy(QComboBox::AdjustToMinimumContentsLengthWithIcon);
    lessonPicker_->setMinimumContentsLength(20);
    chapterLabel->setBuddy(chapterPicker_);
    lessonLabel->setBuddy(lessonPicker_);
    previous_ = new QPushButton(QStringLiteral("上一节"));
    next_ = new QPushButton(QStringLiteral("下一节"));
    run_ = new QPushButton(runIcon(), QStringLiteral("运行本节"));
    run_->setObjectName(QStringLiteral("runLesson"));
    run_->setShortcut(QKeySequence(QStringLiteral("Ctrl+Return")));
    run_->setToolTip(QStringLiteral("保存并运行当前代码（Ctrl+Enter）"));

    navigation->addWidget(chapterLabel);
    navigation->addWidget(chapterPicker_);
    navigation->addSpacing(6);
    navigation->addWidget(lessonLabel);
    navigation->addWidget(lessonPicker_, 1);
    navigation->addWidget(previous_);
    navigation->addWidget(next_);
    navigation->addSpacing(6);
    navigation->addWidget(run_);
    layout->addLayout(navigation);

    auto* split = new QSplitter(Qt::Horizontal);
    split->setChildrenCollapsible(false);
    split->setHandleWidth(9);
    layout->addWidget(split, 1);

    auto* lessonPanel = new QWidget;
    lessonPanel->setObjectName(QStringLiteral("lessonPanel"));
    lessonPanel->setMinimumWidth(410);
    auto* lessonLayout = new QVBoxLayout(lessonPanel);
    lessonLayout->setContentsMargins(0, 0, 0, 0);
    lessonLayout->setSpacing(0);

    auto* guide = new QWidget;
    guide->setObjectName(QStringLiteral("guide"));
    auto* guideLayout = new QVBoxLayout(guide);
    guideLayout->setContentsMargins(14, 11, 14, 12);
    guideLayout->setSpacing(6);
    title_ = new QLabel;
    title_->setObjectName(QStringLiteral("lessonTitle"));
    title_->setTextFormat(Qt::PlainText);
    title_->setWordWrap(true);
    situation_ = new QLabel;
    situation_->setObjectName(QStringLiteral("situation"));
    situation_->setWordWrap(true);
    situation_->setTextInteractionFlags(Qt::TextSelectableByMouse);
    guideLayout->addWidget(title_);
    guideLayout->addWidget(situation_);
    lessonLayout->addWidget(guide);

    auto* codeHeader = new QHBoxLayout;
    codeHeader->setContentsMargins(14, 6, 7, 6);
    fileLabel_ = new QLabel;
    fileLabel_->setObjectName(QStringLiteral("fieldLabel"));
    reset_ = new QPushButton(QStringLiteral("恢复起始代码"));
    reset_->setToolTip(QStringLiteral("可在编辑器中按 Ctrl+Z 撤销"));
    codeHeader->addWidget(fileLabel_, 1);
    codeHeader->addWidget(reset_);
    lessonLayout->addLayout(codeHeader);

    auto* editor = new CodeEditor;
    editor->setTraceCompletionsEnabled(false);
    editor->setToolTip(QStringLiteral("Ctrl+空格打开代码补全"));
    editor->setLineWrapMode(QPlainTextEdit::WidgetWidth);
    code_ = editor;
    lessonLayout->addWidget(code_, 1);
    split->addWidget(lessonPanel);

    auto* outputPanel = new QWidget;
    outputPanel->setObjectName(QStringLiteral("outputPanel"));
    outputPanel->setMinimumWidth(360);
    auto* outputLayout = new QVBoxLayout(outputPanel);
    outputLayout->setContentsMargins(0, 0, 0, 0);
    outputLayout->setSpacing(0);

    auto* outputHeader = new QHBoxLayout;
    outputHeader->setContentsMargins(14, 8, 8, 8);
    auto* outputTitle = new QLabel(QStringLiteral("运行反馈"));
    outputTitle->setObjectName(QStringLiteral("lessonTitle"));
    mastered_ = new QCheckBox(QStringLiteral("已掌握本特性"));
    outputHeader->addWidget(outputTitle);
    outputHeader->addStretch();
    outputHeader->addWidget(mastered_);
    outputLayout->addLayout(outputHeader);

    auto* runFlow = new QWidget;
    runFlow->setObjectName(QStringLiteral("runFlow"));
    auto* flowLayout = new QVBoxLayout(runFlow);
    flowLayout->setContentsMargins(12, 8, 12, 10);
    flowLayout->setSpacing(6);
    runStatus_ = feedbackLabel({}, "runStatus");
    reveal_ = new QPushButton(QStringLiteral("查看预期"));
    auto* runSummary = new QHBoxLayout;
    runSummary->addWidget(runStatus_, 1);
    runSummary->addWidget(reveal_);
    flowLayout->addLayout(runSummary);
    auto* steps = new QHBoxLayout;
    steps->setSpacing(5);
    const std::array phases{QStringLiteral("配置"), QStringLiteral("编译"), QStringLiteral("运行")};
    for (std::size_t index = 0; index < phases.size(); ++index) {
        if (index > 0) {
            auto* arrow = new QLabel(QStringLiteral("→"));
            arrow->setObjectName(QStringLiteral("flowArrow"));
            steps->addWidget(arrow);
        }
        auto* step = new QLabel(phases[index]);
        step->setObjectName(QStringLiteral("runStep"));
        step->setAlignment(Qt::AlignCenter);
        runSteps_[index] = step;
        steps->addWidget(step, 1);
    }
    flowLayout->addLayout(steps);
    outputLayout->addWidget(runFlow);

    resultFeed_ = cardFeed(resultCards_, "results");

    log_ = new QPlainTextEdit;
    log_->setObjectName(QStringLiteral("outputLog"));
    log_->setReadOnly(true);
    log_->setMaximumBlockCount(3000);
    log_->setPlaceholderText(QStringLiteral("运行后可查看 CMake、编译器和程序的输出。"));

    featureCanvas_ = new FeatureCanvas;
    featureCanvas_->setMinimumSize(640, 420);
    auto* diagram = new QScrollArea;
    diagram->setFrameShape(QFrame::NoFrame);
    diagram->setWidgetResizable(true);
    diagram->setWidget(featureCanvas_);

    taskPage_ = cardFeed(taskCards_, "tasks");

    outputTabs_ = new QTabWidget;
    outputTabs_->setObjectName(QStringLiteral("outputTabs"));
    outputTabs_->addTab(resultFeed_, QStringLiteral("结果"));
    outputTabs_->addTab(log_, QStringLiteral("运行日志"));
    outputTabs_->addTab(diagram, QStringLiteral("特性图示"));
    outputTabs_->addTab(taskPage_, QStringLiteral("任务数据"));
    outputLayout->addWidget(outputTabs_, 1);
    split->addWidget(outputPanel);
    split->setStretchFactor(0, 1);
    split->setStretchFactor(1, 1);
    split->setSizes({680, 555});

    statusBar()->setSizeGripEnabled(false);
    progress_ = new QLabel;
    progress_->setObjectName(QStringLiteral("progress"));
    statusBar()->addPermanentWidget(progress_);
    setCentralWidget(central);

    setStyleSheet(QStringLiteral(R"css(
        #workbench { background: #181b25; }
        #lessonPanel, #outputPanel { background: #242937; border: 1px solid #353e51; }
        #guide { background: #27374a; border-bottom: 1px solid #42617d; }
        #lessonTitle { color: #f1f5ff; font-size: 15pt; font-weight: 600; }
        #situation { color: #deebf9; }
        #fieldLabel { color: #a7c9ec; }
        QPushButton, QComboBox {
            background: #2a3244; color: #edf4ff; border: 1px solid #4a5873;
            border-radius: 4px; padding: 5px 9px; min-height: 19px;
        }
        QComboBox { padding-right: 20px; }
        QComboBox QAbstractItemView {
            background: #252c3d; color: #edf4ff; selection-background-color: #395779;
            selection-color: white; outline: none;
        }
        QPushButton:hover:enabled, QComboBox:hover:enabled { background: #35425a; }
        QPushButton:focus, QComboBox:focus, #codeEditor:focus { border-color: #8abaff; }
        QPushButton:disabled, QComboBox:disabled {
            background: #222733; border-color: #374153; color: #929fb7;
        }
        QPushButton#runLesson:enabled { background: #1e4d43; border-color: #56a88a; color: #d9fff0; }
        QPushButton#runLesson:hover:enabled { background: #285e51; }
        QCheckBox { color: #b9e8d1; spacing: 6px; }
        QTabWidget::pane { background: #1e2330; border: 1px solid #353e51; }
        QTabBar::tab {
            background: #252b39; color: #b6c7df; border-bottom: 2px solid transparent;
            padding: 7px 12px;
        }
        QTabBar::tab:selected { background: #313d51; color: #eef6ff; border-bottom-color: #8abaff; }
        QTabBar::tab:hover:!selected { color: #ffffff; }
        QPlainTextEdit#codeEditor, QPlainTextEdit#outputLog {
            background: #1c202b; color: #e8effb; border: 1px solid #343d50;
            selection-background-color: #345677;
        }
        #outputLog { font-family: "Consolas"; }
        #runFlow {
            background: #232c3d; border-top: 1px solid #354159;
            border-bottom: 1px solid #354159;
        }
        #runStatus { color: #e7edf8; font-weight: 600; }
        #runStatus[state="active"] { color: #b7d9ff; }
        #runStatus[state="done"] { color: #a2e5c9; }
        #runStatus[state="failed"] { color: #ffc2ae; }
        #flowArrow { color: #8598b7; }
        #runStep {
            color: #abb9d0; background: #293449; border: 1px solid #3c4963;
            border-radius: 4px; padding: 3px 7px;
        }
        #runStep[state="active"] { background: #29496b; border-color: #79b3ec; color: #e9f5ff; }
        #runStep[state="done"] { background: #243c3c; border-color: #437268; color: #a2e5c9; }
        #runStep[state="failed"] { background: #493337; border-color: #9c6466; color: #ffc2ae; }
        #results, #tasks, #cardFeed { background: #1e2330; }
        #feedbackCard {
            background: #252e3f; border: 1px solid #39465e;
            border-left: 3px solid #576c8c; border-radius: 5px;
        }
        #feedbackCard[tone="changed"] { background: #34323a; border-left-color: #e6b96d; }
        #feedbackCard[tone="positive"] { background: #26373e; border-left-color: #72c9ac; }
        #feedbackCard[tone="negative"] { background: #382d37; border-left-color: #e99f8b; }
        #cardHeading { color: #ecf1fb; font-weight: 600; }
        #cardValue { color: #eff5ff; font-family: "Consolas"; font-size: 12pt; }
        #feedbackCard[tone="changed"] #cardValue { color: #ffdc9d; }
        #feedbackCard[tone="positive"] #cardValue { color: #a2e5c9; }
        #feedbackCard[tone="negative"] #cardValue { color: #ffc2ae; }
        #cardMeta, #previousValue, #feedHint { color: #b8c7df; }
        #cardTag {
            color: #c8d8ef; background: #343f54; border-radius: 3px;
            padding: 2px 6px;
        }
        #feedbackCard[tone="changed"] #cardTag { color: #ffdc9d; background: #4d4030; }
        #feedbackCard[tone="positive"] #cardTag { color: #a2e5c9; background: #304b47; }
        #feedbackCard[tone="negative"] #cardTag { color: #ffc2ae; background: #543b43; }
        #feedbackCard[tone="muted"] #cardTag { color: #bec9dc; background: #303849; }
        QScrollBar { background: #212634; }
        QScrollBar:vertical { width: 10px; }
        QScrollBar:horizontal { height: 10px; }
        QScrollBar::handle { background: #53617a; border-radius: 3px; }
        QScrollBar::handle:vertical { min-height: 24px; }
        QScrollBar::handle:horizontal { min-width: 24px; }
        QScrollBar::add-line, QScrollBar::sub-line { width: 0; height: 0; }
        QScrollBar::add-page, QScrollBar::sub-page { background: transparent; }
        QSplitter::handle:hover { background: #526c8c; }
        QStatusBar { background: #263149; color: #dae8ff; min-height: 24px; }
        QStatusBar::item { border: 0; }
        #progress { color: #b8eace; padding: 0 12px; }
    )css"));

    connect(chapterPicker_, &QComboBox::currentIndexChanged, this, [this](int chapter) {
        selectLesson(chapter, 0);
    });
    connect(lessonPicker_, &QComboBox::currentIndexChanged, this, [this](int lesson) {
        selectLesson(chapterIndex_, lesson);
    });
    connect(previous_, &QPushButton::clicked, this, [this] { moveLesson(-1); });
    connect(next_, &QPushButton::clicked, this, [this] { moveLesson(1); });
    connect(run_, &QPushButton::clicked, this, &WorkbenchWindow::startRun);
    connect(reset_, &QPushButton::clicked, this, [this] {
        QTextCursor cursor(code_->document());
        cursor.select(QTextCursor::Document);
        cursor.insertText(starterCode());
        cursor.movePosition(QTextCursor::Start);
        code_->setTextCursor(cursor);
        code_->setFocus();
    });
    connect(reveal_, &QPushButton::clicked, this, [this] {
        QMessageBox::information(this, QStringLiteral("本节预期输出"),
                                 fromUtf8(selectedScenario()->expected));
    });
    connect(mastered_, &QCheckBox::toggled, this, [this](bool checked) {
        const QString id = lessonId(*selectedScenario());
        if (checked)
            masteredScenarios_.insert(id);
        else
            masteredScenarios_.remove(id);
        saveProgress();
        updateProgress();
    });
}

void WorkbenchWindow::selectLesson(int chapter, int lesson)
{
    const QSignalBlocker blockChapter(chapterPicker_);
    const QSignalBlocker blockLesson(lessonPicker_);
    if (!saveDraft()) {
        chapterPicker_->setCurrentIndex(chapterIndex_);
        lessonPicker_->setCurrentIndex(lessonIndex_);
        return;
    }

    const auto ids = featureChapters.at(chapter).featureIds;
    if (!currentScenario_ || chapter != chapterIndex_) {
        lessonPicker_->clear();
        for (std::size_t offset = 0; offset < ids.size(); offset += 6) {
            const auto found = std::ranges::find(scenarios, ids.substr(offset, 5), &Scenario::id);
            const QString name = fromUtf8(found->name);
            lessonPicker_->addItem(name + QStringLiteral(" · 小实验"));
            lessonPicker_->addItem(name + QStringLiteral(" · 场景练习"));
        }
    }
    const auto found = std::ranges::find(scenarios, ids.substr(6 * (lesson / 2), 5),
                                         &Scenario::id);
    currentScenario_ = static_cast<std::size_t>(found - scenarios.begin());
    chapterIndex_ = chapter;
    lessonIndex_ = lesson;
    lessonKind_ = lesson % 2 == 0 ? LessonKind::Example : LessonKind::Application;
    chapterPicker_->setCurrentIndex(chapterIndex_);
    lessonPicker_->setCurrentIndex(lessonIndex_);

    QFile draft(draftPath());
    code_->setPlainText(draft.open(QIODevice::ReadOnly)
        ? QString::fromUtf8(draft.readAll()) : starterCode());
    code_->document()->setModified(false);
    log_->clear();
    lastResults_.reset();
    clearCards(resultCards_);
    resultCards_->addWidget(feedbackLabel(QStringLiteral("运行本节后，输出会显示在这里。"), "feedHint"));

    const bool application = lessonKind_ == LessonKind::Application;
    outputTabs_->setCurrentIndex(0);
    outputTabs_->setTabVisible(outputTabs_->indexOf(taskPage_), application);
    if (application)
        showTasks(samplePlanner().tasks, false);

    updateGuide();
    const QSignalBlocker blockMastered(mastered_);
    mastered_->setChecked(masteredScenarios_.contains(lessonId(*found)));
    updateProgress();
    setBusy(false);
    updateRunState(RunState::Idle, QStringLiteral("待运行"));
}

void WorkbenchWindow::moveLesson(int offset)
{
    int chapter = chapterIndex_;
    int lesson = lessonIndex_ + offset;
    if (lesson < 0 && chapter > 0) {
        --chapter;
        const auto ids = featureChapters.at(chapter).featureIds;
        lesson = 2 * static_cast<int>((ids.size() + 1) / 6) - 1;
    } else if (lesson == lessonPicker_->count() && chapter + 1 < chapterPicker_->count()) {
        ++chapter;
        lesson = 0;
    }
    selectLesson(chapter, lesson);
}

const Scenario* WorkbenchWindow::selectedScenario() const
{
    return currentScenario_ ? &scenarios[*currentScenario_] : nullptr;
}

QString WorkbenchWindow::scenarioDiskPath(const Scenario& scenario) const
{
    QString id = lessonId(scenario);
    id.replace(QLatin1Char('.'), QLatin1Char('_'));
    return QDir(QStringLiteral(FEATURE_SOURCE_ROOT)).filePath(
        QStringLiteral("workbench/exercises/") + id + exerciseExtension(scenario));
}

QString WorkbenchWindow::editorFileName() const
{
    const auto& scenario = *selectedScenario();
    if (lessonKind_ == LessonKind::Application)
        return fromUtf8(scenario.fileName);
    return scenario.module ? QStringLiteral("demo.ixx") : QStringLiteral("article_demo.hpp");
}

QString WorkbenchWindow::draftPath() const
{
    const auto& scenario = *selectedScenario();
    if (lessonKind_ == LessonKind::Application)
        return scenarioDiskPath(scenario);

    return QDir(QStandardPaths::writableLocation(QStandardPaths::AppDataLocation))
        .filePath(QStringLiteral("examples/") + lessonId(scenario) + QLatin1Char('/')
                  + editorFileName());
}

QString WorkbenchWindow::starterCode() const
{
    const auto& scenario = *selectedScenario();
    if (lessonKind_ == LessonKind::Application)
        return fromUtf8(scenario.starterCode);

    QFile source(QDir(exampleDirectory(scenario)).filePath(editorFileName()));
    if (source.open(QIODevice::ReadOnly))
        return QString::fromUtf8(source.readAll());
    return {};
}

void WorkbenchWindow::updateGuide()
{
    const Scenario& scenario = *selectedScenario();
    const auto& guide = featureGuidance[*currentScenario_];
    const bool application = lessonKind_ == LessonKind::Application;
    const QString name = fromUtf8(scenario.name);
    const QString standard = lessonId(scenario).section(QLatin1Char('.'), 0, 0);
    title_->setText(QStringLiteral("%1 · %2").arg(name, application
        ? QStringLiteral("场景练习") : QStringLiteral("小实验")));
    const QString guideText = application
        ? QStringLiteral("<span style='color:#9ce4c4'>任务</span>　%1")
              .arg(fromUtf8(scenario.situation).toHtmlEscaped())
        : QStringLiteral("<span style='color:#a8d3ff'>先预测</span>　%1<br>"
                         "<span style='color:#f2d292'>动手验证</span>　%2")
              .arg(fromUtf8(guide.prediction).toHtmlEscaped(),
                   fromUtf8(guide.experiment).toHtmlEscaped());
    situation_->setText(guideText);
    fileLabel_->setText(QStringLiteral("C++%1 · %2").arg(standard, editorFileName()));
    reveal_->setVisible(application);
    featureCanvas_->setLesson(lessonId(scenario), name, application
        ? fromUtf8(scenario.situation) : fromUtf8(guide.prediction), application);
}

void WorkbenchWindow::updateProgress()
{
    const auto count = std::ranges::count_if(scenarios, [&](const Scenario& scenario) {
        return masteredScenarios_.contains(lessonId(scenario));
    });
    progress_->setText(QStringLiteral("已掌握 %1 / %2 个特性").arg(count).arg(scenarios.size()));
}

void WorkbenchWindow::loadProgress()
{
    const QString filePath = QDir(QStandardPaths::writableLocation(
                                      QStandardPaths::AppDataLocation))
                                 .filePath(QStringLiteral("progress.json"));
    QFile file(filePath);
    if (!file.exists() || !file.open(QIODevice::ReadOnly))
        return;

    QJsonParseError error;
    const QJsonDocument document = QJsonDocument::fromJson(file.readAll(), &error);
    if (error.error != QJsonParseError::NoError || !document.isObject()) {
        statusBar()->showMessage(QStringLiteral("进度文件格式异常，当前进度仍可继续保存。"), 5000);
        return;
    }
    const QJsonArray array = document.object().value(QStringLiteral("mastered")).toArray();
    for (const QJsonValue& value : array) {
        if (value.isString())
            masteredScenarios_.insert(value.toString());
    }
}

void WorkbenchWindow::saveProgress()
{
    const QString directory = QStandardPaths::writableLocation(
        QStandardPaths::AppDataLocation);
    if (!QDir().mkpath(directory)) {
        statusBar()->showMessage(QStringLiteral("无法创建进度保存目录。"), 5000);
        return;
    }

    QJsonArray array;
    for (const Scenario& scenario : scenarios) {
        const QString id = lessonId(scenario);
        if (masteredScenarios_.contains(id))
            array.append(id);
    }

    QJsonObject root;
    root.insert(QStringLiteral("mastered"), array);
    QSaveFile file(QDir(directory).filePath(QStringLiteral("progress.json")));
    if (!file.open(QIODevice::WriteOnly)
        || file.write(QJsonDocument(root).toJson(QJsonDocument::Indented)) < 0
        || !file.commit()) {
        statusBar()->showMessage(QStringLiteral("无法保存进度：%1").arg(file.errorString()), 5000);
    }
}

bool WorkbenchWindow::saveDraft()
{
    if (!currentScenario_ || !code_->document()->isModified())
        return true;

    const QString path = draftPath();
    if (!writeTextFile(path, code_->toPlainText())) {
        statusBar()->showMessage(QStringLiteral("无法保存草稿：%1").arg(path));
        return false;
    }
    code_->document()->setModified(false);
    return true;
}

QString WorkbenchWindow::runnerRoot() const
{
    return QDir(QStandardPaths::writableLocation(QStandardPaths::AppLocalDataLocation))
        .filePath(QStringLiteral("runner"));
}

bool WorkbenchWindow::prepareRunner()
{
    const Scenario* scenario = selectedScenario();
    if (!scenario)
        return false;

    QString id = lessonId(*scenario);
    id.replace(QLatin1Char('.'), QLatin1Char('_'));
    const QString role = lessonKind_ == LessonKind::Example
        ? QStringLiteral("example")
        : QStringLiteral("exercise");
    activeRunRoot_ = QDir(runnerRoot()).filePath(id + QLatin1Char('/') + role);
    QString buildVariant = QStringLiteral(FEATURE_GENERATOR).trimmed().toLower();
    if (buildVariant.isEmpty())
        buildVariant = QStringLiteral("default");
    buildVariant.replace(QRegularExpression(QStringLiteral("[^a-z0-9_.-]+")),
                         QStringLiteral("_"));

    const QString platform = QStringLiteral(FEATURE_GENERATOR_PLATFORM).trimmed().toLower();
    if (!platform.isEmpty()) {
        QString safePlatform = platform;
        safePlatform.replace(QRegularExpression(QStringLiteral("[^a-z0-9_.-]+")),
                             QStringLiteral("_"));
        buildVariant += QStringLiteral("-") + safePlatform;
    }

    const QString toolset = QStringLiteral(FEATURE_GENERATOR_TOOLSET).trimmed().toLower();
    if (!toolset.isEmpty()) {
        QString safeToolset = toolset;
        safeToolset.replace(QRegularExpression(QStringLiteral("[^a-z0-9_.-]+")),
                            QStringLiteral("_"));
        buildVariant += QStringLiteral("-") + safeToolset;
    }

    activeBuildRoot_ = QDir(activeRunRoot_).filePath(
        QStringLiteral("build/") + buildVariant);
    if (!QDir().mkpath(activeRunRoot_))
        return false;

    if (!writeRunnerCMakeLists())
        return false;

    if (lessonKind_ == LessonKind::Example) {
        if (!writeTextFile(QDir(activeRunRoot_).filePath(editorFileName()), code_->toPlainText()))
            return false;

        QString main;
        if (scenario->module)
            main += QStringLiteral("import practice.math;\n");
        main += QStringLiteral("#include \"article_demo.hpp\"\n"
                               "int main() { return article::run(); }\n");
        return writeTextFile(QDir(activeRunRoot_).filePath(QStringLiteral("main.cpp")), main);
    }

    return prepareExerciseFiles() && writeExerciseMain();
}

bool WorkbenchWindow::prepareExerciseFiles()
{
    const Scenario* scenario = selectedScenario();
    if (!scenario)
        return false;

    const QString contextPath = QDir(QStringLiteral(FEATURE_SOURCE_ROOT))
        .filePath(QStringLiteral("workbench/src/scenario_context.hpp"));
    QFile contextFile(contextPath);
    if (!contextFile.open(QIODevice::ReadOnly)) {
        appendOutput(QStringLiteral("无法读取场景数据类型：%1\n").arg(contextPath));
        return false;
    }

    if (!writeTextFile(QDir(activeRunRoot_).filePath(QStringLiteral("scenario_context.hpp")),
                       QString::fromUtf8(contextFile.readAll()))) {
        appendOutput(QStringLiteral("无法复制场景数据类型。\n"));
        return false;
    }
    if (!writeTextFile(QDir(activeRunRoot_).filePath(editorFileName()), code_->toPlainText())) {
        appendOutput(QStringLiteral("无法写入本次运行的代码副本。\n"));
        return false;
    }
    return true;
}

bool WorkbenchWindow::writeRunnerCMakeLists() const
{
    const Scenario* scenario = selectedScenario();
    if (!scenario)
        return false;

    bool parsed = false;
    const int standard = lessonId(*scenario).section(QLatin1Char('.'), 0, 0).toInt(&parsed);
    if (!parsed)
        return false;

    const QString path = QDir(activeRunRoot_).filePath(QStringLiteral("CMakeLists.txt"));
    return writeTextFile(path, runnerCmake(standard, scenario->module ? editorFileName() : QString{}));
}

bool WorkbenchWindow::writeExerciseMain() const
{
    const Scenario* scenario = selectedScenario();
    if (!scenario)
        return false;

    QString source;
    if (scenario->module) {
        source = QStringLiteral(R"cpp(import study.plan;
#include "scenario_context.hpp"
#include <iostream>
#include <string>

int main()
{
    Planner planner = samplePlanner();
    const std::string result = "available minutes: "
        + std::to_string(available_minutes(55, 15));
    const bool passed = result == R"expected(%1)expected";
    std::cout << "RESULT\t" << result << '\n';
    std::cout << "CHECK\t" << (passed ? "PASS" : "FAIL") << '\n';
    for (const auto& task : planner.tasks) {
        std::cout << "TASK\t" << task.id << '\t' << task.title << '\t'
                  << task.minutes << '\t' << task.priority << '\t'
                  << (task.completed ? "done" : "todo") << '\t' << task.topic << '\n';
    }
    return passed ? 0 : 1;
}
)cpp").arg(fromUtf8(scenario->expected));
    } else {
        source = QStringLiteral(R"cpp(#include "solution.cpp"
#include "scenario_context.hpp"
#include <iostream>

int main()
{
    Planner planner = samplePlanner();
    const std::string result = run(planner);
    const bool passed = result == R"expected(%1)expected";
    std::cout << "RESULT\t" << result << '\n';
    std::cout << "CHECK\t" << (passed ? "PASS" : "FAIL") << '\n';
    for (const auto& task : planner.tasks) {
        std::cout << "TASK\t" << task.id << '\t' << task.title << '\t'
                  << task.minutes << '\t' << task.priority << '\t'
                  << (task.completed ? "done" : "todo") << '\t' << task.topic << '\n';
    }
    return passed ? 0 : 1;
}
)cpp").arg(fromUtf8(scenario->expected));
    }
    return writeTextFile(QDir(activeRunRoot_).filePath(QStringLiteral("main.cpp")), source);
}

bool WorkbenchWindow::writeTextFile(const QString& path, const QString& contents) const
{
    if (!QDir().mkpath(QFileInfo(path).absolutePath()))
        return false;

    QSaveFile file(path);
    if (!file.open(QIODevice::WriteOnly))
        return false;
    const QByteArray bytes = contents.toUtf8();
    if (file.write(bytes) != bytes.size())
        return false;
    return file.commit();
}

void WorkbenchWindow::startRun()
{
    if (busy_ || !selectedScenario() || !saveDraft())
        return;

    clearCards(resultCards_);
    resultCards_->addWidget(feedbackLabel(QStringLiteral("等待程序输出…"), "feedHint"));
    if (lessonKind_ == LessonKind::Application)
        showTasks(samplePlanner().tasks, false);
    log_->clear();
    executionOutput_.clear();
    outputTabs_->setCurrentIndex(0);
    processStep_ = ProcessStep::Configure;
    featureCanvas_->setActualResult({});
    setBusy(true);
    updateRunState(RunState::Running, QStringLiteral("准备运行"));

    if (!prepareRunner()) {
        appendOutput(QStringLiteral("无法准备本节的运行文件。\n"));
        finishRun(-1, false);
        return;
    }

    QStringList arguments{
        QStringLiteral("-S"), activeRunRoot_,
        QStringLiteral("-B"), activeBuildRoot_
    };
    const Scenario& scenario = *selectedScenario();
    if (lessonKind_ == LessonKind::Example || scenario.id == "20.03") {
        const QString directory = exampleDirectory(scenario);
        if (directory.isEmpty()) {
            appendOutput(QStringLiteral("找不到当前特性的示例目录。\n"));
            finishRun(-1, false);
            return;
        }
        const auto variable = lessonKind_ == LessonKind::Example
            ? QStringLiteral("-DARTICLE_EXAMPLE_DIR:PATH=")
            : QStringLiteral("-DLESSON_INCLUDE_DIR:PATH=");
        arguments << variable + directory;
    }

    const QString generator = QStringLiteral(FEATURE_GENERATOR);
    if (!generator.isEmpty())
        arguments << QStringLiteral("-G") << generator;

    const QString platform = QStringLiteral(FEATURE_GENERATOR_PLATFORM);
    if (!platform.isEmpty())
        arguments << QStringLiteral("-A") << platform;

    const QString toolset = QStringLiteral(FEATURE_GENERATOR_TOOLSET);
    if (!toolset.isEmpty())
        arguments << QStringLiteral("-T") << toolset;

    const QString compiler = QStringLiteral(FEATURE_CXX_COMPILER);
    if (!compiler.isEmpty())
        arguments << QStringLiteral("-DCMAKE_CXX_COMPILER=") + compiler;

    QProcessEnvironment processEnvironment = QProcessEnvironment::systemEnvironment();
    if (const auto msvc = discoverMsvcToolchain(compiler)) {
        processEnvironment = msvc->environment;
        if (!msvc->resourceCompiler.isEmpty())
            arguments << QStringLiteral("-DCMAKE_RC_COMPILER=") + msvc->resourceCompiler;
        if (!msvc->manifestTool.isEmpty())
            arguments << QStringLiteral("-DCMAKE_MT=") + msvc->manifestTool;
    }
    process_.setProcessEnvironment(processEnvironment);

    const QString makeProgram = QStringLiteral(FEATURE_MAKE_PROGRAM);
    if (!makeProgram.isEmpty() && generator.contains(QStringLiteral("Ninja"), Qt::CaseInsensitive))
        arguments << QStringLiteral("-DCMAKE_MAKE_PROGRAM=") + makeProgram;

    if (!prepareBuildDirectory(activeBuildRoot_, generator, platform, toolset)) {
        appendOutput(QStringLiteral("CMake 生成器已变化，无法清理旧的构建缓存。\n"));
        finishRun(-1, false);
        return;
    }

    startProcess(ProcessStep::Configure, arguments);
}

void WorkbenchWindow::startProcess(ProcessStep step, const QStringList& arguments)
{
    processStep_ = step;
    const QString status = step == ProcessStep::Configure ? QStringLiteral("配置项目")
        : step == ProcessStep::Build ? QStringLiteral("编译当前代码")
                                     : QStringLiteral("执行当前代码");
    updateRunState(RunState::Running, status);
    const QString executable = step == ProcessStep::Execute
        ? resultExecutable(activeBuildRoot_) : QStringLiteral(FEATURE_CMAKE_COMMAND);

    appendOutput(QStringLiteral("\n> %1 %2\n")
                     .arg(QFileInfo(executable).fileName(), arguments.join(QLatin1Char(' '))));
    process_.start(executable, arguments);
}

void WorkbenchWindow::handleProcessFinished(int exitCode, QProcess::ExitStatus status)
{
    readStandardOutput();
    appendOutput(QString::fromUtf8(process_.readAllStandardError()));
    const bool success = status == QProcess::NormalExit && exitCode == 0;
    if (!success || processStep_ == ProcessStep::Execute) {
        finishRun(exitCode, success);
    } else if (processStep_ == ProcessStep::Configure) {
        startProcess(ProcessStep::Build, {
            QStringLiteral("--build"), activeBuildRoot_,
            QStringLiteral("--target"), QStringLiteral("feature_runner"),
            QStringLiteral("--config"), QStringLiteral("Debug"),
            QStringLiteral("--parallel"), QStringLiteral("2")
        });
    } else {
        startProcess(ProcessStep::Execute, {});
    }
}

void WorkbenchWindow::finishRun(int exitCode, bool success)
{
    const bool executed = processStep_ == ProcessStep::Execute;
    const bool application = lessonKind_ == LessonKind::Application;
    RunOutput collected;
    if (executed) {
        const QString output = QString::fromUtf8(executionOutput_);
        appendOutput(output);
        collected = collectRunOutput(output, application);
        if (collected.checkPassed.has_value())
            showTasks(collected.tasks, true);
    }

    const bool checkFailed = collected.checkPassed == false;
    const QString status = executed && !application && exitCode == 77
        ? QStringLiteral("当前工具链暂不支持")
        : success ? (collected.checkPassed == true ? QStringLiteral("检查通过")
                                                  : QStringLiteral("运行完成"))
        : checkFailed ? QStringLiteral("结果与预期不同")
        : executed ? QStringLiteral("程序运行失败，查看日志")
        : processStep_ == ProcessStep::Build ? QStringLiteral("编译失败，查看日志")
                                            : QStringLiteral("配置失败，查看日志");

    if (executed && (success || checkFailed || !collected.values.isEmpty())) {
        showResults(collected.values);
        lastResults_ = collected.values;
    } else {
        clearCards(resultCards_);
        resultCards_->addWidget(feedbackLabel(QStringLiteral("本次未收到程序输出。"), "feedHint"));
    }

    QStringList actual;
    for (const auto& [label, value] : collected.values)
        actual.append(label + QStringLiteral(" = ") + value);
    featureCanvas_->setActualResult(actual.join(QStringLiteral("  ·  ")));

    appendOutput(QStringLiteral("\n%1（退出码 %2）\n").arg(status).arg(exitCode));
    updateRunState(success ? RunState::Completed : RunState::Failed, status);
    outputTabs_->setCurrentIndex(!success && !checkFailed ? 1 : 0);
    setBusy(false);
}

void WorkbenchWindow::updateRunState(RunState state, const QString& status)
{
    const int stage = static_cast<int>(processStep_);
    const auto setAppearance = [](QLabel* label, const char* appearance) {
        label->setProperty("state", QString::fromLatin1(appearance));
        label->style()->unpolish(label);
        label->style()->polish(label);
        label->update();
    };

    runStatus_->setText(status);
    const char* appearance = "idle";
    switch (state) {
    case RunState::Idle: break;
    case RunState::Running: appearance = "active"; break;
    case RunState::Completed: appearance = "done"; break;
    case RunState::Failed: appearance = "failed"; break;
    }
    setAppearance(runStatus_, appearance);

    for (int index = 0; index < static_cast<int>(runSteps_.size()); ++index) {
        const char* step = "idle";
        if (state == RunState::Completed || (state != RunState::Idle && index < stage))
            step = "done";
        else if (state != RunState::Idle && index == stage)
            step = appearance;
        setAppearance(runSteps_[index], step);
    }

    if (state != RunState::Idle) {
        int diagramStage = stage;
        if (state == RunState::Completed)
            diagramStage = 3;
        else if (state == RunState::Failed)
            diagramStage = 4;
        featureCanvas_->setExecutionStage(diagramStage, status);
    }
    statusBar()->showMessage(status);
}

void WorkbenchWindow::showResults(const QList<QPair<QString, QString>>& results)
{
    clearCards(resultCards_);
    const QList<QPair<QString, QString>> empty;
    const auto& previous = lastResults_ ? *lastResults_ : empty;
    QList<bool> matched(previous.size(), false);

    for (const auto& [label, value] : results) {
        qsizetype index = 0;
        while (index < previous.size() && (matched[index] || previous[index].first != label))
            ++index;
        const bool found = index < previous.size();
        const bool changed = found && value != previous[index].second;
        const bool added = lastResults_.has_value() && !found;
        if (found)
            matched[index] = true;

        const char* tone = "neutral";
        if (label == QStringLiteral("检查"))
            tone = value == QStringLiteral("PASS") ? "positive" : "negative";
        else if (changed)
            tone = "changed";
        else if (added)
            tone = "positive";

        QString tag;
        if (changed)
            tag = QStringLiteral("已变化");
        else if (added)
            tag = QStringLiteral("新增");
        else if (found)
            tag = QStringLiteral("与上次相同");

        auto* card = addCard(resultCards_, tone);
        addCardHeading(card, label, tag);
        card->addWidget(feedbackLabel(value.isEmpty() ? QStringLiteral("（空值）") : value,
                                      "cardValue"));
        if (changed) {
            const QString& old = previous[index].second;
            card->addWidget(feedbackLabel(QStringLiteral("上次  %1")
                .arg(old.isEmpty() ? QStringLiteral("（空值）") : old), "previousValue"));
        }
    }

    for (qsizetype index = 0; index < previous.size(); ++index) {
        if (matched[index])
            continue;
        const auto& [label, value] = previous[index];
        auto* card = addCard(resultCards_, "muted");
        addCardHeading(card, label, QStringLiteral("本次无输出"));
        card->addWidget(feedbackLabel(QStringLiteral("上次  %1")
            .arg(value.isEmpty() ? QStringLiteral("（空值）") : value), "previousValue"));
    }

    if (resultCards_->count() == 0)
        resultCards_->addWidget(feedbackLabel(QStringLiteral("程序运行后没有输出。"), "feedHint"));
    resultFeed_->verticalScrollBar()->setValue(0);
}

void WorkbenchWindow::showTasks(const std::vector<StudyTask>& tasks, bool afterRun)
{
    clearCards(taskCards_);
    const auto completed = std::ranges::count(tasks, true, &StudyTask::completed);
    taskCards_->addWidget(feedbackLabel(QStringLiteral("%1 · %2 项任务 · %3 项已完成")
        .arg(afterRun ? QStringLiteral("本次运行后") : QStringLiteral("初始数据"))
        .arg(tasks.size()).arg(completed), "feedHint"));

    for (const auto& task : tasks) {
        auto* card = addCard(taskCards_, task.completed ? "positive" : "neutral");
        addCardHeading(card, fromUtf8(task.title),
                       task.completed ? QStringLiteral("已完成") : QStringLiteral("待办"));
        QString details = QStringLiteral("编号 %1 · %2 分钟 · 优先级 %3")
            .arg(task.id).arg(task.minutes).arg(task.priority);
        if (!task.topic.empty())
            details += QStringLiteral(" · ") + fromUtf8(task.topic);
        card->addWidget(feedbackLabel(details, "cardMeta"));
    }
    taskPage_->verticalScrollBar()->setValue(0);
}

void WorkbenchWindow::readStandardOutput()
{
    const QByteArray bytes = process_.readAllStandardOutput();
    if (processStep_ == ProcessStep::Execute)
        executionOutput_ += bytes;
    else
        appendOutput(QString::fromUtf8(bytes));
}

void WorkbenchWindow::appendOutput(const QString& text)
{
    log_->moveCursor(QTextCursor::End);
    log_->insertPlainText(text);
    log_->moveCursor(QTextCursor::End);
}

void WorkbenchWindow::setBusy(bool busy)
{
    busy_ = busy;
    chapterPicker_->setEnabled(!busy);
    lessonPicker_->setEnabled(!busy);
    previous_->setEnabled(!busy && (chapterIndex_ > 0 || lessonIndex_ > 0));
    next_->setEnabled(!busy && (chapterIndex_ + 1 < chapterPicker_->count()
                               || lessonIndex_ + 1 < lessonPicker_->count()));
    mastered_->setEnabled(!busy);
    reset_->setEnabled(!busy);
    run_->setEnabled(!busy);
    code_->setReadOnly(busy);
}

void WorkbenchWindow::closeEvent(QCloseEvent* event)
{
    if (!saveDraft()) {
        event->ignore();
        return;
    }
    QMainWindow::closeEvent(event);
}
