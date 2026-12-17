#include "mainwindow.hpp"

#include <QCheckBox>
#include <QCloseEvent>
#include <QComboBox>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QHBoxLayout>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QLabel>
#include <QLineEdit>
#include <QPlainTextEdit>
#include <QPushButton>
#include <QSaveFile>
#include <QSplitter>
#include <QStandardPaths>
#include <QStatusBar>
#include <QTabWidget>
#include <QTableWidget>
#include <QHeaderView>
#include <QTextCursor>
#include <QVBoxLayout>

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
target_link_libraries(feature_runner PRIVATE Threads::Threads)
if(MSVC)
    target_compile_options(feature_runner PRIVATE /W4 /permissive- /utf-8 /Zc:__cplusplus)
else()
    target_compile_options(feature_runner PRIVATE -Wall -Wextra -Wpedantic)
endif()
)cmake").arg(standard);

    if (module) {
        text += QStringLiteral(R"cmake(
target_sources(feature_runner PRIVATE
    FILE_SET CXX_MODULES FILES solution.ixx)
)cmake");
    }
    return text;
}
}

WorkbenchWindow::WorkbenchWindow(QWidget* parent)
    : QMainWindow(parent)
{
    setWindowTitle(QStringLiteral("现代 C++ 场景训练台"));
    resize(1480, 1000);
    setMinimumSize(1080, 760);

    buildInterface();
    loadProgress();

    connect(&process_, &QProcess::readyReadStandardOutput, this, [this] {
        appendOutput(QString::fromUtf8(process_.readAllStandardOutput()));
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
    auto* layout = new QVBoxLayout(central);
    layout->setContentsMargins(20, 16, 20, 14);
    layout->setSpacing(11);

    auto* heading = new QHBoxLayout;
    auto* title = new QLabel(QStringLiteral("学习计划板 · 现代 C++ 场景训练"));
    title->setObjectName(QStringLiteral("pageTitle"));
    auto* subtitle = new QLabel(QStringLiteral("每题解决一个计划管理需求。左边是完整实现，右边是你的代码。"));
    subtitle->setObjectName(QStringLiteral("subtitle"));
    auto* titleColumn = new QVBoxLayout;
    titleColumn->addWidget(title);
    titleColumn->addWidget(subtitle);
    heading->addLayout(titleColumn);
    heading->addStretch();
    progress_ = new QLabel;
    progress_->setObjectName(QStringLiteral("progress"));
    heading->addWidget(progress_);
    layout->addLayout(heading);

    auto* navigation = new QHBoxLayout;
    versionPicker_ = new QComboBox;
    versionPicker_->addItem(QStringLiteral("全部标准"), QStringLiteral("all"));
    for (const QString& version : {QStringLiteral("11"), QStringLiteral("14"),
                                   QStringLiteral("17"), QStringLiteral("20"),
                                   QStringLiteral("23")}) {
        versionPicker_->addItem(QStringLiteral("C++") + version, version);
    }
    versionPicker_->setMinimumWidth(145);

    scenarioPicker_ = new QComboBox;
    scenarioPicker_->setMinimumWidth(310);

    search_ = new QLineEdit;
    search_->setPlaceholderText(QStringLiteral("搜索特性或使用场景"));
    search_->setClearButtonEnabled(true);

    navigation->addWidget(new QLabel(QStringLiteral("标准")));
    navigation->addWidget(versionPicker_);
    navigation->addWidget(new QLabel(QStringLiteral("训练场景")));
    navigation->addWidget(scenarioPicker_, 1);
    navigation->addWidget(search_, 1);
    layout->addLayout(navigation);

    situation_ = new QLabel;
    situation_->setObjectName(QStringLiteral("situation"));
    situation_->setWordWrap(true);
    layout->addWidget(situation_);

    auto* editors = new QSplitter(Qt::Horizontal, central);
    auto* referencePanel = new QWidget(editors);
    auto* exercisePanel = new QWidget(editors);
    auto* referenceLayout = new QVBoxLayout(referencePanel);
    auto* exerciseLayout = new QVBoxLayout(exercisePanel);
    referenceLayout->setContentsMargins(0, 0, 6, 0);
    exerciseLayout->setContentsMargins(6, 0, 0, 0);

    auto* leftHeading = new QHBoxLayout;
    auto* leftTitle = new QLabel(QStringLiteral("完整实现"));
    leftTitle->setObjectName(QStringLiteral("panelTitle"));
    auto* leftTag = new QLabel(QStringLiteral("只读"));
    leftTag->setObjectName(QStringLiteral("tag"));
    leftHeading->addWidget(leftTitle);
    leftHeading->addStretch();
    leftHeading->addWidget(leftTag);
    referenceLayout->addLayout(leftHeading);

    referenceCode_ = new QPlainTextEdit;
    referenceCode_->setReadOnly(true);
    referenceCode_->setLineWrapMode(QPlainTextEdit::NoWrap);
    referenceCode_->setObjectName(QStringLiteral("codeEditor"));
    auto* referenceTabs = new QTabWidget;
    referenceTabs->addTab(referenceCode_, QStringLiteral("完整实现"));
    scenarioContext_ = new QPlainTextEdit;
    scenarioContext_->setReadOnly(true);
    scenarioContext_->setLineWrapMode(QPlainTextEdit::NoWrap);
    scenarioContext_->setObjectName(QStringLiteral("codeEditor"));
    QFile contextFile(QDir(QStringLiteral(FEATURE_SOURCE_ROOT))
                          .filePath(QStringLiteral("workbench/src/scenario_context.hpp")));
    if (contextFile.open(QIODevice::ReadOnly))
        scenarioContext_->setPlainText(QString::fromUtf8(contextFile.readAll()));
    referenceTabs->addTab(scenarioContext_, QStringLiteral("计划数据结构"));
    referenceLayout->addWidget(referenceTabs, 1);
    runReferenceButton_ = new QPushButton(QStringLiteral("运行左侧实现"));
    runReferenceButton_->setObjectName(QStringLiteral("referenceButton"));
    referenceLayout->addWidget(runReferenceButton_);

    auto* rightHeading = new QHBoxLayout;
    auto* rightTitle = new QLabel(QStringLiteral("自己完成"));
    rightTitle->setObjectName(QStringLiteral("panelTitle"));
    auto* rightTag = new QLabel(QStringLiteral("可编辑"));
    rightTag->setObjectName(QStringLiteral("tag"));
    rightHeading->addWidget(rightTitle);
    rightHeading->addStretch();
    rightHeading->addWidget(rightTag);
    exerciseLayout->addLayout(rightHeading);

    exerciseCode_ = new QPlainTextEdit;
    exerciseCode_->setLineWrapMode(QPlainTextEdit::NoWrap);
    exerciseCode_->setObjectName(QStringLiteral("codeEditor"));
    exerciseCode_->setPlaceholderText(QStringLiteral("在这里完成场景练习…"));
    exerciseLayout->addWidget(exerciseCode_, 1);

    auto* exerciseButtons = new QHBoxLayout;
    runExerciseButton_ = new QPushButton(QStringLiteral("保存并运行我的代码"));
    runExerciseButton_->setObjectName(QStringLiteral("exerciseButton"));
    exerciseButtons->addWidget(runExerciseButton_);
    exerciseLayout->addLayout(exerciseButtons);

    editors->addWidget(referencePanel);
    editors->addWidget(exercisePanel);
    editors->setStretchFactor(0, 1);
    editors->setStretchFactor(1, 1);
    editors->setSizes({700, 700});
    layout->addWidget(editors, 1);

    auto* resultHeading = new QHBoxLayout;
    auto* resultTitle = new QLabel(QStringLiteral("运行结果"));
    resultTitle->setObjectName(QStringLiteral("panelTitle"));
    auto* resultHint = new QLabel(QStringLiteral("通过状态显示在日志里，任务表显示代码运行后的计划数据。"));
    resultHint->setObjectName(QStringLiteral("subtitle"));
    resultHeading->addWidget(resultTitle);
    resultHeading->addWidget(resultHint);
    resultHeading->addStretch();
    mastered_ = new QCheckBox(QStringLiteral("我已掌握"));
    resultHeading->addWidget(mastered_);
    layout->addLayout(resultHeading);

    outputTabs_ = new QTabWidget;
    const auto addResultPage = [this](QPlainTextEdit*& output, QTableWidget*& table,
                                      const QString& tabName) {
        auto* page = new QWidget;
        auto* pageLayout = new QHBoxLayout(page);
        pageLayout->setContentsMargins(6, 6, 6, 6);

        output = new QPlainTextEdit;
        output->setReadOnly(true);
        output->setObjectName(QStringLiteral("outputLog"));
        output->setPlaceholderText(QStringLiteral("点击上方运行按钮后，这里会显示编译和检查结果。"));

        table = new QTableWidget(0, 5);
        table->setHorizontalHeaderLabels({
            QStringLiteral("编号"), QStringLiteral("学习任务"),
            QStringLiteral("分钟"), QStringLiteral("优先级"),
            QStringLiteral("状态")
        });
        table->horizontalHeader()->setStretchLastSection(true);
        table->horizontalHeader()->setSectionResizeMode(1, QHeaderView::Stretch);
        table->setEditTriggers(QAbstractItemView::NoEditTriggers);
        table->setSelectionBehavior(QAbstractItemView::SelectRows);
        table->setMinimumWidth(460);

        auto* resultSplitter = new QSplitter(Qt::Horizontal, page);
        resultSplitter->addWidget(output);
        resultSplitter->addWidget(table);
        resultSplitter->setStretchFactor(0, 2);
        resultSplitter->setStretchFactor(1, 3);
        pageLayout->addWidget(resultSplitter);
        outputTabs_->addTab(page, tabName);
    };
    addResultPage(referenceOutput_, referenceTable_, QStringLiteral("左侧运行"));
    addResultPage(exerciseOutput_, exerciseTable_, QStringLiteral("我的运行"));
    outputTabs_->setMinimumHeight(210);
    layout->addWidget(outputTabs_);

    setCentralWidget(central);
    setStyleSheet(QStringLiteral(R"css(
        QMainWindow { background: #f3f5f8; }
        QWidget { color: #1d2939; font-family: "Segoe UI", "Microsoft YaHei UI"; font-size: 10pt; }
        #pageTitle { font-size: 21pt; font-weight: 700; color: #182230; }
        #subtitle { color: #667085; }
        #progress { color: #117a65; font-weight: 700; padding: 8px 14px; background: #e3f4ef; border-radius: 12px; }
        #situation { background: #ffffff; border: 1px solid #e4e7ec; border-radius: 10px; padding: 11px 14px; color: #475467; }
        #panelTitle { font-size: 12pt; font-weight: 700; }
        #tag { color: #667085; background: #eaecf0; border-radius: 8px; padding: 3px 8px; }
        QLineEdit, QComboBox { background: white; border: 1px solid #d0d5dd; border-radius: 7px; padding: 8px; }
        QPlainTextEdit#codeEditor { background: #15202b; color: #e6edf3; border: 1px solid #273747; border-radius: 9px; padding: 10px; selection-background-color: #315f79; font-family: "Cascadia Code", "Consolas"; font-size: 10pt; }
        QPlainTextEdit#outputLog { background: #ffffff; color: #253247; border: 1px solid #e4e7ec; border-radius: 8px; padding: 8px; font-family: "Cascadia Code", "Consolas"; }
        QTableWidget { background: white; border: 1px solid #e4e7ec; border-radius: 8px; gridline-color: #eef0f3; }
        QHeaderView::section { background: #eef2f6; color: #475467; padding: 6px; border: 0; font-weight: 700; }
        QPushButton { border: 0; border-radius: 7px; padding: 10px 14px; background: #e9edf2; font-weight: 600; }
        QPushButton:hover { background: #dce3eb; }
        QPushButton#referenceButton { color: white; background: #34495e; }
        QPushButton#referenceButton:hover { background: #263746; }
        QPushButton#exerciseButton { color: white; background: #087e70; }
        QPushButton#exerciseButton:hover { background: #06665b; }
        QPushButton:disabled { color: #98a2b3; background: #eaecf0; }
        QTabWidget::pane { border: 1px solid #e4e7ec; background: white; border-radius: 8px; }
        QTabBar::tab { background: #eaecf0; padding: 7px 14px; margin-right: 4px; border-top-left-radius: 6px; border-top-right-radius: 6px; }
        QTabBar::tab:selected { background: white; color: #087e70; font-weight: 700; }
        QCheckBox { spacing: 7px; font-weight: 600; }
        QStatusBar { color: #667085; }
    )css"));

    connect(versionPicker_, qOverload<int>(&QComboBox::currentIndexChanged), this, [this] {
        refreshScenarios();
    });
    connect(search_, &QLineEdit::textChanged, this, [this] {
        refreshScenarios();
    });
    connect(scenarioPicker_, qOverload<int>(&QComboBox::currentIndexChanged), this, [this] {
        showSelectedScenario();
    });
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
    const QString previousId = selectedScenario()
        ? lessonId(*selectedScenario())
        : QString{};
    const QString version = versionPicker_->currentData().toString();
    const QString query = search_->text().trimmed();

    scenarioPicker_->blockSignals(true);
    scenarioPicker_->clear();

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

    for (const Scenario& scenario : matching) {
        scenarioPicker_->addItem(
            lessonId(scenario) + QStringLiteral("  ") + fromUtf8(scenario.name),
            lessonId(scenario));
    }

    int row = scenarioPicker_->findData(previousId);
    if (row < 0 && scenarioPicker_->count() > 0)
        row = 0;
    scenarioPicker_->setCurrentIndex(row);
    scenarioPicker_->blockSignals(false);

    if (row < 0) {
        saveCurrentExercise();
        currentScenario_.reset();
        exerciseLoaded_ = false;
        situation_->setText(QStringLiteral("没有匹配的场景。"));
        referenceCode_->clear();
        exerciseCode_->clear();
        runReferenceButton_->setEnabled(false);
        runExerciseButton_->setEnabled(false);
        mastered_->setChecked(false);
        return;
    }

    showSelectedScenario();
}

std::optional<std::size_t> WorkbenchWindow::selectedScenarioIndex() const
{
    const QString id = scenarioPicker_->currentData().toString();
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

    const auto index = selectedScenarioIndex();
    if (!index) {
        currentScenario_.reset();
        exerciseLoaded_ = false;
        return;
    }

    currentScenario_ = index;
    const Scenario& scenario = scenarios[*index];
    situation_->setText(lessonId(scenario) + QStringLiteral(" · ")
        + fromUtf8(scenario.name) + QStringLiteral("\n场景：")
        + fromUtf8(scenario.situation));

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

    referenceOutput_->clear();
    exerciseOutput_->clear();
    referenceTable_->setRowCount(0);
    exerciseTable_->setRowCount(0);
    outputTabs_->setCurrentIndex(0);

    runReferenceButton_->setEnabled(true);
    runExerciseButton_->setEnabled(true);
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
        ? QStringLiteral("reference")
        : QStringLiteral("exercise");
    activeRunRoot_ = QDir(runnerRoot()).filePath(id + QLatin1Char('/') + role);
    activeBuildRoot_ = QDir(activeRunRoot_).filePath(QStringLiteral("build"));
    if (!QDir().mkpath(activeRunRoot_))
        return false;

    if (!prepareRunnerFiles(side))
        return false;
    if (!writeRunnerCMakeLists())
        return false;
    return writeRunnerMain();
}

bool WorkbenchWindow::prepareRunnerFiles(RunSide side)
{
    const Scenario* scenario = selectedScenario();
    if (!scenario)
        return false;

    const QString source = side == RunSide::Reference
        ? fromUtf8(scenario->referenceCode)
        : exerciseCode_->toPlainText();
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

bool WorkbenchWindow::writeRunnerMain() const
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
    if (!selectedScenario() || process_.state() != QProcess::NotRunning)
        return;

    if (side == RunSide::Exercise) {
        saveCurrentExercise();
        exerciseLoaded_ = true;
    }

    activeSide_ = side;
    activeAction_ = side == RunSide::Reference
        ? QStringLiteral("--reference")
        : QStringLiteral("--exercise");
    outputTabs_->setCurrentIndex(side == RunSide::Reference ? 0 : 1);
    QPlainTextEdit* output = side == RunSide::Reference
        ? referenceOutput_
        : exerciseOutput_;
    QTableWidget* table = side == RunSide::Reference
        ? referenceTable_
        : exerciseTable_;
    output->clear();
    table->setRowCount(0);
    pendingOutput_.clear();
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

    const QString makeProgram = QStringLiteral(FEATURE_MAKE_PROGRAM);
    if (!makeProgram.isEmpty() && generator.contains(QStringLiteral("Ninja"), Qt::CaseInsensitive))
        arguments << QStringLiteral("-DCMAKE_MAKE_PROGRAM=") + makeProgram;

    startProcess(ProcessStep::Configure, arguments);
}

void WorkbenchWindow::startProcess(ProcessStep step, const QStringList& arguments)
{
    processStep_ = step;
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
        consumeResultLines(pendingOutput_, activeSide_ == RunSide::Reference
            ? referenceTable_ : exerciseTable_);
        pendingOutput_.clear();
    }
    finishRun(exitCode, true);
}

void WorkbenchWindow::finishRun(int exitCode, bool success)
{
    appendOutput(success
        ? QStringLiteral("\n运行结束，退出码 %1。\n").arg(exitCode)
        : QStringLiteral("\n运行失败，退出码 %1。查看日志中的编译或检查信息。\n").arg(exitCode));
    setBusy(false);

    if (activeSide_ == RunSide::Reference && success)
        statusBar()->showMessage(QStringLiteral("左侧场景已运行，计划表已更新。"));
    else if (activeSide_ == RunSide::Exercise && success)
        statusBar()->showMessage(QStringLiteral("右侧场景检查通过，计划表已更新。"));
    else
        statusBar()->showMessage(QStringLiteral("运行未通过，查看日志中的编译错误或 CHECK 结果。"));
}

void WorkbenchWindow::appendOutput(const QString& text)
{
    QPlainTextEdit* output = activeSide_ == RunSide::Reference
        ? referenceOutput_
        : exerciseOutput_;
    output->moveCursor(QTextCursor::End);
    output->insertPlainText(text);
    output->moveCursor(QTextCursor::End);

    pendingOutput_ += text;
    QTableWidget* table = activeSide_ == RunSide::Reference
        ? referenceTable_
        : exerciseTable_;
    int newline = pendingOutput_.indexOf(QLatin1Char('\n'));
    while (newline >= 0) {
        const QString line = pendingOutput_.left(newline).trimmed();
        pendingOutput_.remove(0, newline + 1);
        consumeResultLines(line, table);
        newline = pendingOutput_.indexOf(QLatin1Char('\n'));
    }
}

void WorkbenchWindow::consumeResultLines(const QString& text, QTableWidget* table)
{
    const QString line = text.trimmed();
    if (!line.startsWith(QStringLiteral("TASK\t")))
        return;

    const QStringList fields = line.split(QLatin1Char('\t'));
    if (fields.size() != 6)
        return;

    const int row = table->rowCount();
    table->insertRow(row);
    for (int column = 0; column < 5; ++column)
        table->setItem(row, column, new QTableWidgetItem(fields[column + 1]));
}

void WorkbenchWindow::setBusy(bool busy)
{
    versionPicker_->setEnabled(!busy);
    scenarioPicker_->setEnabled(!busy);
    search_->setEnabled(!busy);
    mastered_->setEnabled(!busy);
    runReferenceButton_->setEnabled(!busy);
    runExerciseButton_->setEnabled(!busy);
    if (busy) {
        if (activeSide_ == RunSide::Reference)
            runReferenceButton_->setEnabled(false);
        else
            runExerciseButton_->setEnabled(false);
        statusBar()->showMessage(QStringLiteral("正在配置、编译并运行，请稍候…"));
    }
}

void WorkbenchWindow::closeEvent(QCloseEvent* event)
{
    saveCurrentExercise();
    saveProgress();
    QMainWindow::closeEvent(event);
}
