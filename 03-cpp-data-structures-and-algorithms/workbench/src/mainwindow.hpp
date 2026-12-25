#pragma once

#include <QJsonObject>
#include <QMainWindow>
#include <QProcess>
#include <QTimer>

#include <array>
#include <vector>

class QCloseEvent;
class QComboBox;
class QDialog;
class QLabel;
class QListWidget;
class QPlainTextEdit;
class QPushButton;
class QScrollArea;
class QSlider;
class QSpinBox;
class CodeEditor;
class VisualCanvas;

class MainWindow final : public QMainWindow {
public:
    explicit MainWindow(QWidget* parent = nullptr);
    ~MainWindow() override;

protected:
    void closeEvent(QCloseEvent* event) override;

private:
    enum class ProcessStep { None, Configure, Build, Execute };

    void buildUi();
    void loadChapter(int chapterIndex, int lessonIndex = 0);
    void moveLesson(int offset);
    void updateLessonControls(bool busy);
    void resetView();
    void showRunState(bool failed);
    void loadExampleCode();
    void startRun();
    void startProcess(ProcessStep step, const QStringList& arguments);
    void handleProcessFinished(int exitCode, QProcess::ExitStatus status);
    void handleOutput(const QByteArray& bytes, bool errorStream);
    void parseTraceLine(const QByteArray& line);
    void stepFrame();
    void togglePlayback();
    void showFrame(int index);
    void stopPlayback();
    void appendLog(const QString& message);
    void setBusy(bool busy);
    bool prepareRunner();
    bool writeTextFile(const QString& path, const QString& contents) const;
    bool saveCode();
    QString codePath(int lessonId) const;
    QString exampleCode() const;
    QString legacyExampleCode(int lessonId) const;
    QString runnerRoot() const;

    QComboBox* chapterPicker_ = nullptr;
    QComboBox* lessonPicker_ = nullptr;
    QPushButton* previousLessonButton_ = nullptr;
    QPushButton* nextLessonButton_ = nullptr;
    QLabel* lessonGuide_ = nullptr;
    QLabel* lessonTitle_ = nullptr;
    QLabel* inputLabel_ = nullptr;
    QSpinBox* valueInput_ = nullptr;
    QPushButton* runButton_ = nullptr;
    QPushButton* stepButton_ = nullptr;
    QPushButton* backButton_ = nullptr;
    QPushButton* sourceButton_ = nullptr;
    QPushButton* playButton_ = nullptr;
    QPushButton* resetButton_ = nullptr;
    QLabel* statusLabel_ = nullptr;
    QLabel* frameCounter_ = nullptr;
    CodeEditor* codeEditor_ = nullptr;
    QPlainTextEdit* buildLog_ = nullptr;
    QDialog* logPanel_ = nullptr;
    QPushButton* diagnostics_ = nullptr;
    QWidget* replay_ = nullptr;
    QSlider* timeline_ = nullptr;
    QListWidget* eventLog_ = nullptr;
    VisualCanvas* canvas_ = nullptr;
    QLabel* pointerChanges_ = nullptr;
    QScrollArea* canvasPage_ = nullptr;

    QProcess process_;
    QTimer playbackTimer_;
    ProcessStep processStep_ = ProcessStep::None;
    QString activeRunRoot_;
    QString activeBuildRoot_;
    QByteArray pendingOutput_;
    QByteArray pendingBuildOutput_;
    int loadedLessonId_ = -1;
    int loadedChapter_ = 0;
    int loadedLesson_ = 0;
    QString runCode_;
    int sourceLine_ = 0;
    std::vector<QJsonObject> frames_;
};
