#pragma once

#include "scenario_catalog.hpp"

#include <QMainWindow>
#include <QProcess>
#include <QSet>

#include <optional>
#include <vector>

class QCheckBox;
class QCloseEvent;
class QComboBox;
class QDialog;
class QLabel;
class QPlainTextEdit;
class QPushButton;
class QScrollArea;
class QVBoxLayout;
class FeatureCanvas;
struct StudyTask;

class WorkbenchWindow final : public QMainWindow {
public:
    explicit WorkbenchWindow(QWidget* parent = nullptr);
    ~WorkbenchWindow() override;

protected:
    void closeEvent(QCloseEvent* event) override;

private:
    enum class LessonKind { Example, Application };
    enum class ProcessStep { Configure, Build, Execute };
    enum class RunState { Idle, Running, Completed, Failed };

    void buildInterface();
    void selectLesson(int chapter, int lesson);
    void moveLesson(int offset);
    void updateGuide();
    QString starterCode() const;
    QString draftPath() const;
    QString editorFileName() const;
    void updateProgress();
    void loadProgress();
    void saveProgress();
    bool saveDraft();
    void startRun();
    bool prepareRunner();
    void startProcess(ProcessStep step, const QStringList& arguments);
    void handleProcessFinished(int exitCode, QProcess::ExitStatus status);
    void finishRun(int exitCode, bool success);
    void updateRunState(RunState state, const QString& status);
    void showResults(const QList<QPair<QString, QString>>& results);
    void showTasks(const std::vector<StudyTask>& tasks, bool afterRun);
    void appendOutput(const QString& text);
    void readStandardOutput();
    void setBusy(bool busy);

    [[nodiscard]] const Scenario* selectedScenario() const;
    [[nodiscard]] QString scenarioDiskPath(const Scenario& scenario) const;
    [[nodiscard]] QString runnerRoot() const;
    [[nodiscard]] bool prepareExerciseFiles();
    [[nodiscard]] bool writeRunnerCMakeLists() const;
    [[nodiscard]] bool writeExerciseMain() const;
    [[nodiscard]] bool writeTextFile(const QString& path, const QString& contents) const;

    QComboBox* chapterPicker_ = nullptr;
    QComboBox* lessonPicker_ = nullptr;
    QLabel* title_ = nullptr;
    QLabel* situation_ = nullptr;
    QLabel* fileLabel_ = nullptr;
    QLabel* progress_ = nullptr;
    QCheckBox* mastered_ = nullptr;
    FeatureCanvas* featureCanvas_ = nullptr;
    QPlainTextEdit* code_ = nullptr;
    QPlainTextEdit* log_ = nullptr;
    QLabel* runStatus_ = nullptr;
    QLabel* resultChanges_ = nullptr;
    QScrollArea* resultFeed_ = nullptr;
    QVBoxLayout* resultCards_ = nullptr;
    QVBoxLayout* taskCards_ = nullptr;
    QWidget* taskPage_ = nullptr;
    QDialog* logPanel_ = nullptr;
    QPushButton* diagnostics_ = nullptr;
    QPushButton* run_ = nullptr;
    QPushButton* previous_ = nullptr;
    QPushButton* next_ = nullptr;
    QPushButton* reveal_ = nullptr;
    QPushButton* reset_ = nullptr;

    QProcess process_;
    QSet<QString> masteredScenarios_;
    std::optional<std::size_t> currentScenario_;
    LessonKind lessonKind_ = LessonKind::Example;
    int chapterIndex_ = 0;
    int lessonIndex_ = 0;
    bool busy_ = false;
    ProcessStep processStep_ = ProcessStep::Configure;
    QString activeRunRoot_;
    QString activeBuildRoot_;
    QByteArray executionOutput_;
    std::optional<QList<QPair<QString, QString>>> lastResults_;
};
