#pragma once

#include "gtest_results.hpp"
#include "lesson_catalog.hpp"

#include <QJsonObject>
#include <QHash>
#include <QMainWindow>
#include <QPixmap>
#include <QProcess>
#include <QTemporaryDir>
#include <QTimer>
#include <array>
#include <memory>

class CodeEditor;
class QComboBox;
class QLabel;
class QLineEdit;
class QListWidget;
class QPlainTextEdit;
class QPushButton;
class QSlider;
class QSpinBox;
class QStackedWidget;
class QTabWidget;
class QTableWidget;
class QTextBrowser;
class QTreeWidget;
class QTreeWidgetItem;
class VisualCanvas;

class Workspace final : public QMainWindow {
public:
    explicit Workspace(const QString& courseId, QWidget* parent = nullptr);
    ~Workspace() override;

private:
    enum class Stage { Idle, Configure, Build, Run };

    void addNavigation();
    void select(int index);
    void goToLesson(int index);
    void syncChapterPickers();
    void moveLesson(int direction);
    int adjacentLesson(int direction) const;
    void updateGuide();
    bool saveDraft();
    void resetTrace();
    void startRun();
    void startProcess(Stage stage, const QString& program, const QStringList& args);
    void finishProcess(int exitCode, QProcess::ExitStatus status);
    void finishRun(const QString& message, bool success);
    void readOutput(bool flush = false);
    void addFrame(const QJsonObject& frame);
    void collectFileOutputs();
    void updateTestStages(int active, bool failed = false);
    void locateSource(int line);
    void showFrame(int index);
    void updateControls();
    bool eventFilter(QObject* watched, QEvent* event) override;

    LearningCourse course_;
    QList<QTreeWidgetItem*> navigation_;
    int current_ = -1;
    const LessonEntry* lesson_ = nullptr;
    QTreeWidget* tree_ = nullptr;
    QComboBox* chapters_ = nullptr;
    QComboBox* lessons_ = nullptr;
    QStackedWidget* sourcePanel_ = nullptr;
    CodeEditor* editor_ = nullptr;
    QTextBrowser* reader_ = nullptr;
    QLabel* heading_ = nullptr;
    QLabel* guide_ = nullptr;
    QPushButton* reveal_ = nullptr;
    QLabel* status_ = nullptr;
    QLabel* frameTitle_ = nullptr;
    std::array<QLabel*, 3> testStages_{};
    GtestResults* testResults_ = nullptr;
    QPushButton* previous_ = nullptr;
    QPushButton* next_ = nullptr;
    QPushButton* run_ = nullptr;
    QPushButton* stop_ = nullptr;
    QPushButton* step_ = nullptr;
    QPushButton* back_ = nullptr;
    QPushButton* sourceLine_ = nullptr;
    QPushButton* play_ = nullptr;
    QSpinBox* input_ = nullptr;
    QStackedWidget* output_ = nullptr;
    QTableWidget* values_ = nullptr;
    QLabel* picture_ = nullptr;
    QPixmap preview_;
    VisualCanvas* canvas_ = nullptr;
    QListWidget* timeline_ = nullptr;
    QSlider* scrubber_ = nullptr;
    QPlainTextEdit* log_ = nullptr;
    QTabWidget* tabs_ = nullptr;
    QPlainTextEdit* fileInput_ = nullptr;
    QLineEdit* fileArguments_ = nullptr;
    QProcess process_;
    QTimer playback_;
    QTimer timeout_;
    std::unique_ptr<QTemporaryDir> scratch_;
    QList<QJsonObject> frames_;
    QByteArray pending_;
    QString runCode_;
    QString activeTest_;
    QHash<QString, QList<QJsonObject>> testObservations_;
    std::optional<GtestReport> priorTestReport_;
    qsizetype testObservationCount_ = 0;
    int frameLine_ = 0;
    Stage stage_ = Stage::Idle;
    QString cancellation_;
};
