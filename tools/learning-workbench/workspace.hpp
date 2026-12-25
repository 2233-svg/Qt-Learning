#pragma once

#include "gtest_results.hpp"
#include "io_cards.hpp"
#include "lesson_catalog.hpp"

#include <QJsonObject>
#include <QElapsedTimer>
#include <QHash>
#include <QMainWindow>
#include <QPixmap>
#include <QProcess>
#include <QTemporaryDir>
#include <QTimer>
#include <memory>

class CodeEditor;
class ConcurrencyView;
class CourseEvidence;
class IoProcessView;
class QComboBox;
class QDialog;
class QLabel;
class QLineEdit;
class QMenu;
class QPlainTextEdit;
class QPushButton;
class QSpinBox;
class QStackedWidget;
class VisualCanvas;

class Workspace final : public QMainWindow {
public:
    explicit Workspace(const QString& courseId, QWidget* parent = nullptr);
    ~Workspace() override;

private:
    enum class Stage { Idle, Configure, Build, Run };

    void addNavigation();
    void select(int index);
    void syncChapterPickers();
    void moveLesson(int direction);
    int adjacentLesson(int direction) const;
    bool saveDraft();
    void resetTrace();
    void startRun();
    void startProcess(Stage stage, const QString& program, const QStringList& args);
    void finishProcess(int exitCode, QProcess::ExitStatus status);
    void finishRun(const QString& message, bool success);
    void readOutput(bool flush = false);
    void addFrame(const QJsonObject& frame);
    void locateSource(int line);
    void updatePreview();
    void showFrame(int index);
    void updateControls();
    void updateOptions();
    int chapterAnchor() const;
    bool eventFilter(QObject* watched, QEvent* event) override;

    LearningCourse course_;
    int current_ = -1;
    const LessonEntry* lesson_ = nullptr;
    QComboBox* chapters_ = nullptr;
    QComboBox* lessons_ = nullptr;
    CodeEditor* editor_ = nullptr;
    QLabel* heading_ = nullptr;
    QLabel* guide_ = nullptr;
    QLabel* status_ = nullptr;
    QLabel* frameTitle_ = nullptr;
    GtestResults* testResults_ = nullptr;
    IoCards* cards_ = nullptr;
    ConcurrencyView* concurrency_ = nullptr;
    IoProcessView* ioProcess_ = nullptr;
    CourseEvidence* evidence_ = nullptr;
    QPushButton* previous_ = nullptr;
    QPushButton* next_ = nullptr;
    QPushButton* run_ = nullptr;
    QPushButton* stop_ = nullptr;
    QPushButton* sourceLine_ = nullptr;
    QPushButton* play_ = nullptr;
    QSpinBox* input_ = nullptr;
    QStackedWidget* output_ = nullptr;
    QLabel* picture_ = nullptr;
    QPixmap preview_;
    VisualCanvas* canvas_ = nullptr;
    QPlainTextEdit* log_ = nullptr;
    QPlainTextEdit* fileInput_ = nullptr;
    QLineEdit* fileArguments_ = nullptr;
    QProcess process_;
    QTimer playback_;
    QTimer timeout_;
    QElapsedTimer phaseClock_;
    std::unique_ptr<QTemporaryDir> scratch_;
    QList<QJsonObject> frames_;
    QByteArray pending_;
    QString runCode_;
    QString activeTest_;
    QHash<QString, QList<QJsonObject>> testObservations_;
    std::optional<GtestReport> priorTestReport_;
    std::optional<IoFileReport> priorIoFiles_;
    qsizetype testObservationCount_ = 0;
    int frameLine_ = 0;
    Stage stage_ = Stage::Idle;
    QString cancellation_;
    QDialog* logPanel_ = nullptr;
    QPushButton* logLink_ = nullptr;
    QMenu* options_ = nullptr;
    QComboBox* framePicker_ = nullptr;
    QWidget* replay_ = nullptr;
    bool playbackUseful_ = false;
    int projectAnchor_ = -1;
};
