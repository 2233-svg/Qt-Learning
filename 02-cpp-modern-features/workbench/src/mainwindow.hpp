#pragma once

#include "scenario_catalog.hpp"

#include <QMainWindow>
#include <QProcess>
#include <QSet>

#include <optional>
#include <string_view>

class QCheckBox;
class QCloseEvent;
class QComboBox;
class QLabel;
class QLineEdit;
class QListWidget;
class QPlainTextEdit;
class QPushButton;
class QTableWidget;
class QTabWidget;
class FeatureCanvas;

class WorkbenchWindow final : public QMainWindow {
public:
    explicit WorkbenchWindow(QWidget* parent = nullptr);
    ~WorkbenchWindow() override;

protected:
    void closeEvent(QCloseEvent* event) override;

private:
    enum class RunSide { Reference, Exercise };
    enum class ProcessStep { Configure, Build, Execute };

    void buildInterface();
    void refreshScenarios();
    void showSelectedScenario();
    void updateProgress();
    void loadProgress();
    void saveProgress();
    void saveCurrentExercise();
    void startRun(RunSide side);
    bool prepareRunner(RunSide side);
    void startProcess(ProcessStep step, const QStringList& arguments);
    void handleProcessFinished(int exitCode, QProcess::ExitStatus status);
    void finishRun(int exitCode, bool success);
    void updateComparison();
    void updateFeatureCanvas(const QTableWidget* resultTable, bool success,
                             const QString& status);
    void appendOutput(const QString& text);
    void consumeResultLines(const QString& text,
                            QTableWidget* resultTable,
                            QTableWidget* taskTable);
    void setBusy(bool busy);

    [[nodiscard]] std::optional<std::size_t> selectedScenarioIndex() const;
    [[nodiscard]] const Scenario* selectedScenario() const;
    [[nodiscard]] QString scenarioDiskPath(const Scenario& scenario) const;
    [[nodiscard]] QString runnerRoot() const;
    [[nodiscard]] bool prepareExerciseFiles();
    [[nodiscard]] bool writeRunnerCMakeLists() const;
    [[nodiscard]] bool writeExerciseMain() const;
    [[nodiscard]] bool writeTextFile(const QString& path, const QString& contents) const;

    QComboBox* versionPicker_ = nullptr;
    QListWidget* scenarioList_ = nullptr;
    QLineEdit* search_ = nullptr;
    QLabel* situation_ = nullptr;
    QLabel* progress_ = nullptr;
    QCheckBox* mastered_ = nullptr;
    QTabWidget* referenceTabs_ = nullptr;
    QPlainTextEdit* articleCode_ = nullptr;
    QPlainTextEdit* exampleSupport_ = nullptr;
    QPlainTextEdit* referenceCode_ = nullptr;
    QPlainTextEdit* scenarioContext_ = nullptr;
    FeatureCanvas* featureCanvas_ = nullptr;
    QPlainTextEdit* exerciseCode_ = nullptr;
    QPlainTextEdit* referenceOutput_ = nullptr;
    QPlainTextEdit* exerciseOutput_ = nullptr;
    QTableWidget* referenceResultTable_ = nullptr;
    QTableWidget* exerciseResultTable_ = nullptr;
    QTableWidget* exerciseTable_ = nullptr;
    QTableWidget* comparison_ = nullptr;
    QPushButton* runReferenceButton_ = nullptr;
    QPushButton* runExerciseButton_ = nullptr;
    QTabWidget* outputTabs_ = nullptr;

    QProcess process_;
    QSet<QString> masteredScenarios_;
    std::optional<std::size_t> currentScenario_;
    RunSide activeSide_ = RunSide::Reference;
    ProcessStep processStep_ = ProcessStep::Configure;
    QString activeRunRoot_;
    QString activeBuildRoot_;
    QByteArray exampleOutput_;
    QString pendingOutput_;
    bool exerciseLoaded_ = false;
};
