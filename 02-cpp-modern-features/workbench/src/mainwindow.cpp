#include "mainwindow.hpp"
#include "code_editor.hpp"
#include "feature_canvas.hpp"
#include "feature_guidance.hpp"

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
#include <QHash>
#include <QHeaderView>
#include <QHBoxLayout>
#include <QIcon>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QLabel>
#include <QLineEdit>
#include <QListWidget>
#include <QPainter>
#include <QPlainTextEdit>
#include <QProcessEnvironment>
#include <QPushButton>
#include <QRegularExpression>
#include <QSaveFile>
#include <QSplitter>
#include <QStandardPaths>
#include <QStatusBar>
#include <QTabWidget>
#include <QTableWidget>
#include <QTextCursor>
#include <QVBoxLayout>
#include <QVersionNumber>
#ifdef Q_OS_WIN
#include <qt_windows.h>
#endif

#include <algorithm>
#include <format>
#include <ranges>
#include <span>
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

void configureOutputTable(QTableWidget* table)
{
    table->setAlternatingRowColors(true);
    table->setEditTriggers(QAbstractItemView::NoEditTriggers);
    table->setSelectionBehavior(QAbstractItemView::SelectRows);
    table->verticalHeader()->hide();
    table->verticalHeader()->setDefaultSectionSize(27);
    table->horizontalHeader()->setDefaultAlignment(Qt::AlignLeft | Qt::AlignVCenter);
}

QString fromUtf8(std::string_view text)
{
    return QString::fromUtf8(text.data(), static_cast<qsizetype>(text.size()));
}

std::span<const Scenario> allScenarios()
{
    return scenarios;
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

void addResultRow(QTableWidget* table, const QString& label, const QString& value)
{
    const int row = table->rowCount();
    table->insertRow(row);
    table->setItem(row, 0, new QTableWidgetItem(label));
    table->setItem(row, 1, new QTableWidgetItem(value));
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

QString runnerCmake(int standard, bool module)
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
    set_property(SOURCE main.cpp APPEND PROPERTY OBJECT_DEPENDS
        "${ARTICLE_EXAMPLE_DIR}/article_demo.hpp")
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
target_link_libraries(feature_runner PRIVATE Threads::Threads)
if(MSVC)
    target_compile_options(feature_runner PRIVATE /W4 /permissive- /utf-8 /Zc:__cplusplus)
else()
    target_compile_options(feature_runner PRIVATE -Wall -Wextra -Wpedantic)
endif()
)cmake").arg(standard);

    if (module) {
        text += QStringLiteral(R"cmake(
set(module_source solution.ixx)
set(module_dir "${CMAKE_CURRENT_SOURCE_DIR}")
if(DEFINED ARTICLE_EXAMPLE_DIR)
    set(module_source "${ARTICLE_EXAMPLE_DIR}/demo.ixx")
    set(module_dir "${ARTICLE_EXAMPLE_DIR}")
endif()
target_sources(feature_runner PRIVATE
    FILE_SET CXX_MODULES BASE_DIRS "${module_dir}" FILES "${module_source}")
)cmake");
    }
    return text;
}
}

WorkbenchWindow::WorkbenchWindow(QWidget* parent)
    : QMainWindow(parent)
{
    setWindowTitle(QStringLiteral("现代 C++ 场景训练台"));
    resize(1480, 920);
    setMinimumSize(1080, 720);

    buildInterface();
    loadProgress();

#ifdef Q_OS_WIN
    process_.setCreateProcessArgumentsModifier([](QProcess::CreateProcessArguments* args) {
        args->flags |= CREATE_NO_WINDOW;
    });
#endif
    connect(&process_, &QProcess::readyReadStandardOutput, this, [this] {
        const QByteArray output = process_.readAllStandardOutput();
        if (activeSide_ == RunSide::Reference && processStep_ == ProcessStep::Execute)
            exampleOutput_ += output;
        else
            appendOutput(QString::fromUtf8(output));
    });
    connect(&process_, &QProcess::readyReadStandardError, this, [this] {
        appendOutput(QString::fromUtf8(process_.readAllStandardError()));
    });
    connect(&process_, &QProcess::finished, this,
            [this](int exitCode, QProcess::ExitStatus status) {
                handleProcessFinished(exitCode, status);
            });
    connect(&process_, &QProcess::errorOccurred, this,
            [this](QProcess::ProcessError error) {
                if (error == QProcess::FailedToStart) {
                    appendOutput(QStringLiteral("无法启动构建工具：%1\n")
                                     .arg(process_.errorString()));
                    finishRun(-1, false);
                }
            });

    refreshScenarios();
    statusBar()->showMessage(QStringLiteral("从真实的学习计划场景练习 C++ 特性。"));
}

WorkbenchWindow::~WorkbenchWindow() = default;

void WorkbenchWindow::buildInterface()
{
    auto* central = new QWidget(this);
    central->setObjectName(QStringLiteral("workbench"));
    auto* layout = new QVBoxLayout(central);
    layout->setContentsMargins(0, 0, 0, 0);
    layout->setSpacing(0);

    auto* toolbar = new QWidget(central);
    toolbar->setObjectName(QStringLiteral("commandBar"));
    auto* commands = new QHBoxLayout(toolbar);
    commands->setContentsMargins(10, 6, 10, 6);

    const QIcon play = runIcon();
    runReferenceButton_ = new QPushButton(play, QStringLiteral("运行示例"));
    runReferenceButton_->setObjectName(QStringLiteral("referenceButton"));
    runExerciseButton_ = new QPushButton(play, QStringLiteral("保存并运行我的代码"));
    runExerciseButton_->setObjectName(QStringLiteral("exerciseButton"));
    commands->addWidget(runReferenceButton_);
    commands->addWidget(runExerciseButton_);
    auto* divider = new QFrame(toolbar);
    divider->setObjectName(QStringLiteral("toolbarDivider"));
    divider->setFixedSize(1, 20);
    commands->addWidget(divider);

    auto* versionLabel = new QLabel(QStringLiteral("C++ 标准"));
    versionLabel->setObjectName(QStringLiteral("muted"));
    versionPicker_ = new QComboBox;
    versionPicker_->setAccessibleName(versionLabel->text());
    versionPicker_->addItem(QStringLiteral("全部标准"), QStringLiteral("all"));
    for (const QString& version : {QStringLiteral("11"), QStringLiteral("14"),
                                   QStringLiteral("17"), QStringLiteral("20"),
                                   QStringLiteral("23")}) {
        versionPicker_->addItem(QStringLiteral("C++") + version, version);
    }
    versionPicker_->setMinimumWidth(110);
    commands->addWidget(versionLabel);
    commands->addWidget(versionPicker_);
    commands->addStretch();
    layout->addWidget(toolbar);

    auto* workspace = new QSplitter(Qt::Horizontal, central);
    workspace->setChildrenCollapsible(false);
    auto* workArea = new QSplitter(Qt::Vertical, workspace);
    workArea->setChildrenCollapsible(false);
    auto* editorArea = new QWidget;
    auto* editorLayout = new QVBoxLayout(editorArea);
    editorLayout->setContentsMargins(0, 0, 0, 0);
    editorLayout->setSpacing(0);

    situation_ = new QLabel(editorArea);
    situation_->setObjectName(QStringLiteral("situation"));
    situation_->setTextFormat(Qt::PlainText);
    situation_->setWordWrap(true);
    editorLayout->addWidget(situation_);

    auto* editors = new QSplitter(Qt::Horizontal, editorArea);
    editors->setChildrenCollapsible(false);
    referenceTabs_ = new QTabWidget;
    referenceTabs_->setObjectName(QStringLiteral("editorTabs"));
    articleCode_ = new CodeEditor;
    articleCode_->setReadOnly(true);
    referenceTabs_->addTab(articleCode_, QStringLiteral("特性示例"));
    featureCanvas_ = new FeatureCanvas;
    referenceTabs_->addTab(featureCanvas_, QStringLiteral("特性视图"));
    exampleSupport_ = new CodeEditor;
    exampleSupport_->setReadOnly(true);
    referenceTabs_->addTab(exampleSupport_, QStringLiteral("示例辅助代码"));
    referenceTabs_->setTabVisible(2, false);
    referenceCode_ = new CodeEditor;
    referenceCode_->setReadOnly(true);
    referenceTabs_->addTab(referenceCode_, QStringLiteral("练习参考"));
    scenarioContext_ = new CodeEditor;
    scenarioContext_->setReadOnly(true);
    QFile contextFile(QDir(QStringLiteral(FEATURE_SOURCE_ROOT))
                          .filePath(QStringLiteral("workbench/src/scenario_context.hpp")));
    if (contextFile.open(QIODevice::ReadOnly))
        scenarioContext_->setPlainText(QString::fromUtf8(contextFile.readAll()));
    referenceTabs_->addTab(scenarioContext_, QStringLiteral("计划数据结构"));

    auto* exerciseTabs = new QTabWidget;
    exerciseTabs->setObjectName(QStringLiteral("editorTabs"));
    auto* exerciseEditor = new CodeEditor;
    exerciseEditor->setTraceCompletionsEnabled(false);
    exerciseCode_ = exerciseEditor;
    exerciseCode_->setPlaceholderText(QStringLiteral("在这里完成场景练习。Ctrl+空格可打开补全。"));
    exerciseTabs->addTab(exerciseCode_, QStringLiteral("我的代码"));

    editors->addWidget(referenceTabs_);
    editors->addWidget(exerciseTabs);
    editors->setStretchFactor(0, 1);
    editors->setStretchFactor(1, 1);
    editors->setSizes({560, 560});
    editorLayout->addWidget(editors, 1);
    workArea->addWidget(editorArea);

    auto* outputPanel = new QWidget;
    outputPanel->setObjectName(QStringLiteral("outputPanel"));
    auto* outputLayout = new QVBoxLayout(outputPanel);
    outputLayout->setContentsMargins(0, 0, 0, 0);
    outputLayout->setSpacing(0);
    auto* outputHeader = new QWidget(outputPanel);
    outputHeader->setObjectName(QStringLiteral("dockTitleBar"));
    auto* resultHeading = new QHBoxLayout(outputHeader);
    resultHeading->setContentsMargins(10, 2, 10, 2);
    auto* resultTitle = new QLabel(QStringLiteral("输出"));
    resultTitle->setObjectName(QStringLiteral("dockTitle"));
    resultHeading->addWidget(resultTitle);
    resultHeading->addStretch();
    mastered_ = new QCheckBox(QStringLiteral("我已掌握"));
    resultHeading->addWidget(mastered_);
    outputLayout->addWidget(outputHeader);

    outputTabs_ = new QTabWidget;
    const auto addResultPage = [this](QPlainTextEdit*& output,
                                      QTableWidget*& resultTable,
                                      const QString& tabName,
                                      QTableWidget** taskTable = nullptr) {
        auto* page = new QWidget;
        auto* pageLayout = new QHBoxLayout(page);
        pageLayout->setContentsMargins(0, 0, 0, 0);

        resultTable = new QTableWidget(0, 2);
        resultTable->setHorizontalHeaderLabels({QStringLiteral("结果项"), QStringLiteral("结果值")});
        resultTable->horizontalHeader()->setSectionResizeMode(1, QHeaderView::Stretch);
        resultTable->horizontalHeader()->setSectionResizeMode(0, QHeaderView::ResizeToContents);
        resultTable->setMinimumWidth(250);
        configureOutputTable(resultTable);

        output = new QPlainTextEdit;
        output->setReadOnly(true);
        output->setObjectName(QStringLiteral("outputLog"));
        output->setPlaceholderText(QStringLiteral("这里保留 CMake 和编译器日志。"));

        auto* resultTabs = new QTabWidget;
        resultTabs->addTab(resultTable, QStringLiteral("结果概览"));
        resultTabs->addTab(output, QStringLiteral("编译日志"));
        outputTabs_->addTab(page, tabName);

        if (!taskTable) {
            pageLayout->addWidget(resultTabs);
            return;
        }

        auto* tasks = new QTableWidget(0, 5);
        *taskTable = tasks;
        tasks->setHorizontalHeaderLabels({
            QStringLiteral("编号"), QStringLiteral("学习任务"),
            QStringLiteral("分钟"), QStringLiteral("优先级"),
            QStringLiteral("状态")
        });
        tasks->horizontalHeader()->setSectionResizeMode(QHeaderView::ResizeToContents);
        tasks->horizontalHeader()->setSectionResizeMode(1, QHeaderView::Stretch);
        tasks->setMinimumWidth(325);
        configureOutputTable(tasks);

        auto* resultSplitter = new QSplitter(Qt::Horizontal, page);
        resultSplitter->setChildrenCollapsible(false);
        resultSplitter->addWidget(resultTabs);
        resultSplitter->addWidget(tasks);
        resultSplitter->setStretchFactor(0, 1);
        resultSplitter->setStretchFactor(1, 1);
        resultSplitter->setSizes({470, 620});
        pageLayout->addWidget(resultSplitter);
    };
    addResultPage(referenceOutput_, referenceResultTable_, QStringLiteral("示例运行"));
    addResultPage(exerciseOutput_, exerciseResultTable_, QStringLiteral("我的运行"), &exerciseTable_);
    comparison_ = new QTableWidget(0, 3);
    comparison_->setHorizontalHeaderLabels({QStringLiteral("结果项"), QStringLiteral("示例实际输出"),
                                            QStringLiteral("我的实际输出")});
    configureOutputTable(comparison_);
    comparison_->horizontalHeader()->setSectionResizeMode(0, QHeaderView::ResizeToContents);
    comparison_->horizontalHeader()->setSectionResizeMode(1, QHeaderView::Stretch);
    comparison_->horizontalHeader()->setSectionResizeMode(2, QHeaderView::Stretch);
    outputTabs_->addTab(comparison_, QStringLiteral("并排看两次运行"));
    outputTabs_->setTabToolTip(outputTabs_->indexOf(comparison_),
        QStringLiteral("运行示例和自己的代码后查看。两边使用各自实际产生的结果项。"));
    outputTabs_->setMinimumHeight(172);
    outputLayout->addWidget(outputTabs_, 1);
    workArea->addWidget(outputPanel);
    workArea->setStretchFactor(0, 1);
    workArea->setStretchFactor(1, 0);
    workArea->setSizes({560, 270});

    auto* explorer = new QWidget;
    explorer->setObjectName(QStringLiteral("explorer"));
    explorer->setMinimumWidth(212);
    auto* explorerLayout = new QVBoxLayout(explorer);
    explorerLayout->setContentsMargins(0, 0, 0, 0);
    explorerLayout->setSpacing(0);
    auto* explorerTitle = new QLabel(QStringLiteral("场景资源管理器"));
    explorerTitle->setObjectName(QStringLiteral("dockTitleBar"));
    explorerTitle->setContentsMargins(10, 5, 10, 5);
    explorerLayout->addWidget(explorerTitle);

    auto* searchLayout = new QHBoxLayout;
    searchLayout->setContentsMargins(8, 7, 8, 6);
    search_ = new QLineEdit;
    search_->setPlaceholderText(QStringLiteral("搜索编号、特性或场景"));
    search_->setAccessibleName(search_->placeholderText());
    search_->setClearButtonEnabled(true);
    searchLayout->addWidget(search_);
    explorerLayout->addLayout(searchLayout);
    scenarioList_ = new QListWidget;
    scenarioList_->setAccessibleName(explorerTitle->text());
    scenarioList_->setHorizontalScrollBarPolicy(Qt::ScrollBarAlwaysOff);
    scenarioList_->setTextElideMode(Qt::ElideRight);
    scenarioList_->setUniformItemSizes(true);
    explorerLayout->addWidget(scenarioList_, 1);

    workspace->addWidget(workArea);
    workspace->addWidget(explorer);
    workspace->setStretchFactor(0, 1);
    workspace->setStretchFactor(1, 0);
    workspace->setSizes({1190, 270});
    layout->addWidget(workspace, 1);

    statusBar()->setSizeGripEnabled(false);
    progress_ = new QLabel;
    progress_->setObjectName(QStringLiteral("progress"));
    statusBar()->addPermanentWidget(progress_);

    setCentralWidget(central);
    setStyleSheet(QStringLiteral(R"css(
        #workbench, #explorer, #outputPanel { background: #252526; }
        #commandBar { background: #2d2d30; border-bottom: 1px solid #38383d; }
        #toolbarDivider { background: #4d4d53; }
        #muted { color: #b1b1ba; }
        #situation {
            background: #29292d;
            border-bottom: 1px solid #3d3d42;
            color: #ddddE5;
            padding: 8px 12px;
        }
        #dockTitleBar { background: #303034; color: #eeeeF2; font-weight: 600; }
        #dockTitle { color: #eeeeF2; font-weight: 600; padding: 3px 0; }

        QPushButton {
            background: #333337;
            border: 1px solid #4e4e55;
            border-radius: 3px;
            padding: 4px 10px;
            min-height: 20px;
        }
        QPushButton#exerciseButton { background: #3b3550; border-color: #71628e; }
        QPushButton:hover:enabled, QPushButton#exerciseButton:hover:enabled { background: #494353; }
        QPushButton:pressed:enabled, QPushButton#exerciseButton:pressed:enabled { background: #302b3e; }
        QPushButton:focus, QPushButton#exerciseButton:focus { border-color: #a78bfa; }
        QPushButton:disabled, QPushButton#exerciseButton:disabled {
            background: #2d2d30;
            border-color: #414146;
        }
        QLineEdit {
            background: #1e1e1e;
            border: 1px solid #4e4e55;
            border-radius: 2px;
            padding: 5px 6px;
        }
        QLineEdit:focus { border-color: #a78bfa; }
        QComboBox { min-height: 26px; }
        QListWidget {
            background: #252526;
            border: 0;
            outline: 0;
        }
        QListWidget::item {
            padding: 5px 8px;
            border-left: 2px solid transparent;
        }
        QListWidget::item:hover:!selected { background: #323237; }
        QListWidget::item:selected {
            background: #3b354d;
            color: #ffffff;
            border-left: 2px solid #a78bfa;
        }
        QListWidget::item:disabled { color: #85858e; }

        QTabWidget::pane { background: #1e1e1e; border: 1px solid #38383d; }
        QTabBar::tab {
            background: #2d2d30;
            color: #c0c0c8;
            border-top: 2px solid transparent;
            border-right: 1px solid #38383d;
            padding: 4px 12px;
        }
        QTabBar::tab:hover:!selected { background: #37373b; color: #ffffff; }
        QTabBar::tab:selected { background: #1e1e1e; color: #ffffff; border-top-color: #a78bfa; }
        #editorTabs QTabBar::tab { padding: 6px 14px; }
        QPlainTextEdit#codeEditor, QPlainTextEdit#outputLog {
            background: #1e1e1e;
            border: 1px solid #1e1e1e;
            selection-background-color: #3d506b;
        }
        QPlainTextEdit#codeEditor:focus { border-color: #665483; }
        QPlainTextEdit#outputLog { font-family: "Consolas"; }
        QTableWidget { border: 0; gridline-color: #333337; }
        QTableWidget::item { padding: 3px 6px; }
        QHeaderView::section {
            background: #2d2d30;
            color: #dbdbe1;
            padding: 5px 6px;
            border: 0;
            border-right: 1px solid #37373d;
            border-bottom: 1px solid #424248;
        }
        QSplitter::handle { background: #333337; }
        QSplitter::handle:hover { background: #736393; }
        QCheckBox { spacing: 6px; }
        QStatusBar {
            background: #302942;
            border-top: 1px solid #564768;
            color: #e8dcff;
            min-height: 24px;
        }
        QStatusBar::item { border: 0; }
        #progress { color: #e8dcff; padding: 0 9px; }
    )css"));

    connect(versionPicker_, qOverload<int>(&QComboBox::currentIndexChanged), this, [this] {
        refreshScenarios();
    });
    connect(search_, &QLineEdit::textChanged, this, [this] {
        refreshScenarios();
    });
    connect(scenarioList_, &QListWidget::currentRowChanged,
            this, &WorkbenchWindow::showSelectedScenario);
    connect(runReferenceButton_, &QPushButton::clicked, this, [this] {
        startRun(RunSide::Reference);
    });
    connect(runExerciseButton_, &QPushButton::clicked, this, [this] {
        startRun(RunSide::Exercise);
    });
    connect(mastered_, &QCheckBox::toggled, this, [this](bool checked) {
        const Scenario* scenario = selectedScenario();
        if (!scenario)
            return;
        const QString id = lessonId(*scenario);
        if (checked)
            masteredScenarios_.insert(id);
        else
            masteredScenarios_.remove(id);
        saveProgress();
        updateProgress();
    });
}

void WorkbenchWindow::refreshScenarios()
{
    const auto* previousItem = scenarioList_->currentItem();
    const QString previousId = previousItem ? previousItem->data(Qt::UserRole).toString() : QString{};
    const QString version = versionPicker_->currentData().toString();
    const QString query = search_->text().trimmed();

    scenarioList_->blockSignals(true);
    scenarioList_->clear();

    auto matching = allScenarios() | std::views::filter([&](const Scenario& scenario) {
        const QString id = lessonId(scenario);
        const QString name = fromUtf8(scenario.name);
        const QString situation = fromUtf8(scenario.situation);
        const bool matchesVersion = version == QStringLiteral("all")
            || id.startsWith(version + QLatin1Char('.'));
        const bool matchesQuery = query.isEmpty()
            || id.contains(query, Qt::CaseInsensitive)
            || name.contains(query, Qt::CaseInsensitive)
            || situation.contains(query, Qt::CaseInsensitive);
        return matchesVersion && matchesQuery;
    });

    int row = 0;
    for (const Scenario& scenario : matching) {
        const QString id = lessonId(scenario);
        const QString title = id + QStringLiteral("  ") + fromUtf8(scenario.name);
        auto* item = new QListWidgetItem(title, scenarioList_);
        item->setData(Qt::UserRole, id);
        item->setToolTip(title);
        if (id == previousId)
            row = scenarioList_->count() - 1;
    }
    scenarioList_->setCurrentRow(row);
    scenarioList_->blockSignals(false);
    showSelectedScenario();
}

std::optional<std::size_t> WorkbenchWindow::selectedScenarioIndex() const
{
    const auto* item = scenarioList_->currentItem();
    if (!item)
        return std::nullopt;
    const QString id = item->data(Qt::UserRole).toString();
    const auto items = allScenarios();
    const auto found = std::ranges::find_if(items, [&](const Scenario& scenario) {
        return lessonId(scenario) == id;
    });
    if (found == items.end())
        return std::nullopt;
    return static_cast<std::size_t>(std::distance(items.begin(), found));
}

const Scenario* WorkbenchWindow::selectedScenario() const
{
    const auto index = selectedScenarioIndex();
    return index ? &scenarios[*index] : nullptr;
}

QString WorkbenchWindow::scenarioDiskPath(const Scenario& scenario) const
{
    QString id = lessonId(scenario);
    id.replace(QLatin1Char('.'), QLatin1Char('_'));
    return QDir(QStringLiteral(FEATURE_SOURCE_ROOT)).filePath(
        QStringLiteral("workbench/exercises/") + id + exerciseExtension(scenario));
}

void WorkbenchWindow::showSelectedScenario()
{
    saveCurrentExercise();

    referenceOutput_->clear();
    exerciseOutput_->clear();
    referenceResultTable_->setRowCount(0);
    exerciseResultTable_->setRowCount(0);
    comparison_->setRowCount(0);
    exerciseTable_->setRowCount(0);
    outputTabs_->setCurrentIndex(0);
    referenceTabs_->setCurrentIndex(0);
    referenceTabs_->setTabVisible(2, false);
    exampleSupport_->clear();

    const auto index = selectedScenarioIndex();
    currentScenario_ = index;
    runReferenceButton_->setEnabled(index.has_value());
    runExerciseButton_->setEnabled(index.has_value());
    mastered_->setEnabled(index.has_value());
    if (!index) {
        situation_->setText(QStringLiteral("没有匹配的场景。"));
        articleCode_->clear();
        referenceCode_->clear();
        exerciseCode_->clear();
        mastered_->setChecked(false);
        return;
    }

    const Scenario& scenario = scenarios[*index];
    featureCanvas_->setScenario(lessonId(scenario), fromUtf8(scenario.name),
                                fromUtf8(scenario.situation), fromUtf8(scenario.expected));
    referenceTabs_->setCurrentWidget(featureCanvas_);
    situation_->setText(lessonId(scenario) + QStringLiteral(" · ")
        + fromUtf8(scenario.name) + QStringLiteral("\n接着做场景：")
        + fromUtf8(scenario.situation));
    for (const auto& guide : featureGuidance) {
        if (guide.id != scenario.id)
            continue;
        situation_->setText(lessonId(scenario) + QStringLiteral(" · ") + fromUtf8(scenario.name)
            + QStringLiteral("\n运行前预测：") + fromUtf8(guide.prediction)
            + QStringLiteral("\n先改特性示例：") + fromUtf8(guide.experiment)
            + QStringLiteral("\n接着做右侧场景：") + fromUtf8(scenario.situation));
        break;
    }

    const QString directory = exampleDirectory(scenario);
    QFile example(QDir(directory).filePath(QStringLiteral("article_demo.hpp")));
    const bool hasExample = !directory.isEmpty() && example.open(QIODevice::ReadOnly);
    articleCode_->setPlainText(hasExample ? QString::fromUtf8(example.readAll())
                                        : QStringLiteral("无法读取特性示例。"));
    runReferenceButton_->setEnabled(hasExample);
    if (hasExample) {
        const QStringList supportingFiles{QStringLiteral("demo.ixx"), QStringLiteral("config.hpp"),
                                          QStringLiteral("generator.hpp")};
        for (const QString& name : supportingFiles) {
            QFile support(QDir(directory).filePath(name));
            if (support.open(QIODevice::ReadOnly)) {
                exampleSupport_->setPlainText(QString::fromUtf8(support.readAll()));
                referenceTabs_->setTabText(2, name);
                referenceTabs_->setTabVisible(2, true);
                break;
            }
        }
    }

    referenceCode_->setPlainText(fromUtf8(scenario.referenceCode));

    QFile savedExercise(scenarioDiskPath(scenario));
    if (savedExercise.open(QIODevice::ReadOnly))
        exerciseCode_->setPlainText(QString::fromUtf8(savedExercise.readAll()));
    else
        exerciseCode_->setPlainText(fromUtf8(scenario.starterCode));
    exerciseLoaded_ = true;

    mastered_->blockSignals(true);
    mastered_->setChecked(masteredScenarios_.contains(lessonId(scenario)));
    mastered_->blockSignals(false);

    updateProgress();
}

void WorkbenchWindow::updateProgress()
{
    const auto count = std::ranges::count_if(allScenarios(), [&](const Scenario& scenario) {
        return masteredScenarios_.contains(lessonId(scenario));
    });
    progress_->setText(QString::fromStdString(
        std::format("{} / {} 场景已掌握", count, allScenarios().size())));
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
    for (const Scenario& scenario : allScenarios()) {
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

void WorkbenchWindow::saveCurrentExercise()
{
    if (!exerciseLoaded_ || !currentScenario_)
        return;

    const Scenario& scenario = scenarios[*currentScenario_];
    const QString path = scenarioDiskPath(scenario);
    QSaveFile file(path);
    if (file.open(QIODevice::WriteOnly)) {
        const QByteArray code = exerciseCode_->toPlainText().toUtf8();
        if (file.write(code) == code.size())
            file.commit();
    }
    exerciseLoaded_ = false;
}

QString WorkbenchWindow::runnerRoot() const
{
    return QDir(QStandardPaths::writableLocation(QStandardPaths::AppLocalDataLocation))
        .filePath(QStringLiteral("runner"));
}

bool WorkbenchWindow::prepareRunner(RunSide side)
{
    const Scenario* scenario = selectedScenario();
    if (!scenario)
        return false;

    QString id = lessonId(*scenario);
    id.replace(QLatin1Char('.'), QLatin1Char('_'));
    const QString role = side == RunSide::Reference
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

    if (side == RunSide::Reference) {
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

    const QString source = exerciseCode_->toPlainText();
    const QString solutionName = scenario->module
        ? QStringLiteral("solution.ixx")
        : QStringLiteral("solution.cpp");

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
    if (!writeTextFile(QDir(activeRunRoot_).filePath(solutionName), source)) {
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
    return writeTextFile(path, runnerCmake(standard, scenario->module));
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
                  << (task.completed ? "done" : "todo") << '\n';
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
                  << (task.completed ? "done" : "todo") << '\n';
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

void WorkbenchWindow::startRun(RunSide side)
{
    const Scenario* scenario = selectedScenario();
    if (!scenario || process_.state() != QProcess::NotRunning)
        return;

    if (side == RunSide::Exercise) {
        saveCurrentExercise();
        exerciseLoaded_ = true;
    }

    activeSide_ = side;
    processStep_ = ProcessStep::Configure;
    referenceTabs_->setCurrentWidget(featureCanvas_);
    outputTabs_->setCurrentIndex(side == RunSide::Reference ? 0 : 1);
    QPlainTextEdit* output = side == RunSide::Reference
        ? referenceOutput_
        : exerciseOutput_;
    QTableWidget* resultTable = side == RunSide::Reference
        ? referenceResultTable_
        : exerciseResultTable_;
    output->clear();
    resultTable->setRowCount(0);
    if (side == RunSide::Exercise)
        exerciseTable_->setRowCount(0);
    exampleOutput_.clear();
    pendingOutput_.clear();
    featureCanvas_->setActualResult({});
    featureCanvas_->setExecutionStage(0, QStringLiteral("正在配置 CMake"));
    output->appendPlainText(QStringLiteral("准备编译场景代码…"));
    setBusy(true);

    if (!prepareRunner(side)) {
        appendOutput(QStringLiteral("准备隔离运行目录失败。"));
        finishRun(-1, false);
        return;
    }

    QStringList arguments{
        QStringLiteral("-S"), activeRunRoot_,
        QStringLiteral("-B"), activeBuildRoot_
    };
    if (side == RunSide::Reference) {
        const QString directory = exampleDirectory(*scenario);
        if (directory.isEmpty()
            || !QFileInfo::exists(QDir(directory).filePath(QStringLiteral("article_demo.hpp")))) {
            appendOutput(QStringLiteral("找不到当前特性的示例文件。\n"));
            finishRun(-1, false);
            return;
        }
        arguments << QStringLiteral("-DARTICLE_EXAMPLE_DIR:PATH=") + directory;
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
        appendOutput(QStringLiteral("检测到 CMake 生成器已变化，但无法清理旧的构建缓存。\n"));
        finishRun(-1, false);
        return;
    }

    startProcess(ProcessStep::Configure, arguments);
}

void WorkbenchWindow::startProcess(ProcessStep step, const QStringList& arguments)
{
    processStep_ = step;
    const int stage = step == ProcessStep::Configure ? 0
        : step == ProcessStep::Build ? 1 : 2;
    const QString status = step == ProcessStep::Configure ? QStringLiteral("配置项目")
        : step == ProcessStep::Build ? QStringLiteral("编译当前代码")
                                     : QStringLiteral("执行并检查结果");
    featureCanvas_->setExecutionStage(stage, status);
    QString executable = QStringLiteral(FEATURE_CMAKE_COMMAND);
    if (step == ProcessStep::Execute)
        executable = resultExecutable(activeBuildRoot_);

    appendOutput(QStringLiteral("\n> %1 %2\n")
                     .arg(QFileInfo(executable).fileName(), arguments.join(QLatin1Char(' '))));
    process_.start(executable, arguments);
}

void WorkbenchWindow::handleProcessFinished(int exitCode, QProcess::ExitStatus status)
{
    const bool success = status == QProcess::NormalExit && exitCode == 0;
    if (processStep_ == ProcessStep::Execute && activeSide_ == RunSide::Reference) {
        exampleOutput_ += process_.readAllStandardOutput();
        for (const auto& rawLine : QString::fromUtf8(exampleOutput_).split(QLatin1Char('\n'))) {
            const QString line = rawLine.trimmed();
            if (line.isEmpty())
                continue;

            // 短示例输出“标题: 内容”，展示时只拆分第一个分隔符。
            const qsizetype separator = line.indexOf(QStringLiteral(": "));
            if (separator > 0)
                addResultRow(referenceResultTable_, line.left(separator),
                             line.mid(separator + 1).trimmed());
            else
                addResultRow(referenceResultTable_, QStringLiteral("输出"), line);
        }
    }
    if (!success) {
        finishRun(exitCode, false);
        return;
    }

    if (processStep_ == ProcessStep::Configure) {
        appendOutput(QStringLiteral("\n配置完成，开始编译…\n"));
        startProcess(ProcessStep::Build, {
            QStringLiteral("--build"), activeBuildRoot_,
            QStringLiteral("--target"), QStringLiteral("feature_runner"),
            QStringLiteral("--config"), QStringLiteral("Debug"),
            QStringLiteral("--parallel"), QStringLiteral("2")
        });
        return;
    }

    if (processStep_ == ProcessStep::Build) {
        appendOutput(QStringLiteral("\n编译完成，运行场景检查…\n"));
        startProcess(ProcessStep::Execute, {});
        return;
    }

    if (!pendingOutput_.isEmpty()) {
        if (activeSide_ == RunSide::Exercise)
            consumeResultLines(pendingOutput_, exerciseResultTable_, exerciseTable_);
        pendingOutput_.clear();
    }
    finishRun(exitCode, true);
}

void WorkbenchWindow::finishRun(int exitCode, bool success)
{
    if (activeSide_ == RunSide::Reference) {
        const bool skipped = processStep_ == ProcessStep::Execute && exitCode == 77;
        const QString result = skipped ? QStringLiteral("当前工具链暂不支持")
            : success ? QStringLiteral("已完成") : QStringLiteral("失败，请查看编译日志");
        addResultRow(referenceResultTable_, QStringLiteral("运行状态"), result);
        updateComparison();
        updateFeatureCanvas(referenceResultTable_, success, result);
        appendOutput(QStringLiteral("\n%1（退出码 %2）。\n").arg(result).arg(exitCode));
        setBusy(false);
        statusBar()->showMessage(result);
        return;
    }

    appendOutput(success
        ? QStringLiteral("\n运行结束，退出码 %1。\n").arg(exitCode)
        : QStringLiteral("\n运行失败，退出码 %1。查看日志中的编译或检查信息。\n").arg(exitCode));
    updateComparison();
    updateFeatureCanvas(exerciseResultTable_, success,
                        success ? QStringLiteral("运行检查通过")
                                : QStringLiteral("运行失败，查看编译日志"));
    setBusy(false);

    if (success)
        statusBar()->showMessage(QStringLiteral("右侧场景检查通过，计划表已更新。"));
    else
        statusBar()->showMessage(QStringLiteral("运行未通过，查看日志中的编译错误或 CHECK 结果。"));
}

void WorkbenchWindow::updateComparison()
{
    comparison_->setRowCount(0);
    QHash<QString, QList<int>> rowsByLabel;
    for (int side = 0; side < 2; ++side) {
        const auto* table = side == 0 ? referenceResultTable_ : exerciseResultTable_;
        QHash<QString, qsizetype> occurrences;
        for (int index = 0; index < table->rowCount(); ++index) {
            const auto label = table->item(index, 0)->text();
            auto& matching = rowsByLabel[label];
            const auto occurrence = occurrences[label]++;
            if (occurrence == matching.size()) {
                matching.append(comparison_->rowCount());
                comparison_->insertRow(comparison_->rowCount());
                comparison_->setItem(matching.back(), 0, new QTableWidgetItem(label));
            }
            comparison_->setItem(matching.at(occurrence), side + 1,
                new QTableWidgetItem(table->item(index, 1)->text()));
        }
    }
    comparison_->resizeRowsToContents();
}

void WorkbenchWindow::updateFeatureCanvas(const QTableWidget* resultTable,
                                          bool success, const QString& status)
{
    QStringList actualResults;
    for (int row = 0; row < resultTable->rowCount(); ++row) {
        const auto* label = resultTable->item(row, 0);
        const auto* value = resultTable->item(row, 1);
        if (!label || !value || label->text() == QStringLiteral("检查")
            || label->text() == QStringLiteral("运行状态"))
            continue;
        actualResults << label->text() + QStringLiteral(" = ") + value->text();
    }
    featureCanvas_->setActualResult(actualResults.join(QStringLiteral("  ·  ")));
    featureCanvas_->setExecutionStage(success ? 3 : 4,
                                      status);
}

void WorkbenchWindow::appendOutput(const QString& text)
{
    QPlainTextEdit* output = activeSide_ == RunSide::Reference
        ? referenceOutput_
        : exerciseOutput_;
    output->moveCursor(QTextCursor::End);
    output->insertPlainText(text);
    output->moveCursor(QTextCursor::End);

    if (activeSide_ != RunSide::Exercise)
        return;

    pendingOutput_ += text;
    int newline = pendingOutput_.indexOf(QLatin1Char('\n'));
    while (newline >= 0) {
        const QString line = pendingOutput_.left(newline).trimmed();
        pendingOutput_.remove(0, newline + 1);
        consumeResultLines(line, exerciseResultTable_, exerciseTable_);
        newline = pendingOutput_.indexOf(QLatin1Char('\n'));
    }
}

void WorkbenchWindow::consumeResultLines(const QString& text,
                                         QTableWidget* resultTable,
                                         QTableWidget* taskTable)
{
    const QString line = text.trimmed();
    if (line.startsWith(QStringLiteral("RESULT\t"))) {
        const QString value = line.mid(QStringLiteral("RESULT\t").size()).trimmed();
        QStringList rows;
        if (value.contains(QLatin1Char(';'))) {
            rows = value.split(QLatin1Char(';'), Qt::SkipEmptyParts);
        } else {
            rows.append(value);
        }

        for (const QString& rawRow : rows) {
            const QString rowText = rawRow.trimmed();
            QString label = QStringLiteral("结果");
            QString displayValue = rowText;
            const int equalSign = rowText.indexOf(QLatin1Char('='));
            const int colon = rowText.indexOf(QLatin1Char(':'));
            const int separator = equalSign >= 0 ? equalSign : colon;
            if (separator > 0) {
                label = rowText.left(separator).trimmed();
                displayValue = rowText.mid(separator + 1).trimmed();
            }

            const int resultRow = resultTable->rowCount();
            resultTable->insertRow(resultRow);
            resultTable->setItem(resultRow, 0, new QTableWidgetItem(label));
            resultTable->setItem(resultRow, 1, new QTableWidgetItem(displayValue));
        }
        return;
    }

    if (line.startsWith(QStringLiteral("CHECK\t"))) {
        const int resultRow = resultTable->rowCount();
        resultTable->insertRow(resultRow);
        resultTable->setItem(resultRow, 0, new QTableWidgetItem(QStringLiteral("检查")));
        const QString check = line.mid(QStringLiteral("CHECK\t").size());
        auto* status = new QTableWidgetItem(check);
        if (check == QStringLiteral("PASS"))
            status->setForeground(QColor("#89d185"));
        else if (check == QStringLiteral("FAIL"))
            status->setForeground(QColor("#f48771"));
        resultTable->setItem(resultRow, 1, status);
        return;
    }

    if (!line.startsWith(QStringLiteral("TASK\t")))
        return;

    const QStringList fields = line.split(QLatin1Char('\t'));
    if (fields.size() != 6)
        return;

    const int row = taskTable->rowCount();
    taskTable->insertRow(row);
    for (int column = 0; column < 5; ++column)
        taskTable->setItem(row, column, new QTableWidgetItem(fields[column + 1]));
}

void WorkbenchWindow::setBusy(bool busy)
{
    versionPicker_->setEnabled(!busy);
    scenarioList_->setEnabled(!busy);
    search_->setEnabled(!busy);
    mastered_->setEnabled(!busy);
    runReferenceButton_->setEnabled(!busy);
    runExerciseButton_->setEnabled(!busy);
    if (busy) {
        statusBar()->showMessage(QStringLiteral("正在配置、编译并运行，请稍候…"));
    }
}

void WorkbenchWindow::closeEvent(QCloseEvent* event)
{
    saveCurrentExercise();
    saveProgress();
    QMainWindow::closeEvent(event);
}
