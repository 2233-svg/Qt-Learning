#pragma once

#include <QJsonObject>
#include <QMainWindow>
#include <QProcess>
#include <QTimer>

#include <vector>

class QComboBox;
class QLabel;
class QListWidget;
class QPlainTextEdit;
class QPushButton;
class QSlider;
class QSpinBox;
class QTabWidget;
class CodeEditor;
class VisualCanvas;

class MainWindow final : public QMainWindow {
public:
    explicit MainWindow(QWidget* parent = nullptr);
    ~MainWindow() override;

private:
    enum class ProcessStep { None, Configure, Build, Execute };

    void buildUi();
    void resetView();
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
    void saveCode();
    QString codePath(const QString& algorithm) const;
    QString currentAlgorithm() const;
    QString exampleCode(const QString& algorithm) const;
    QString legacyExampleCode(const QString& algorithm) const;
    QString packagedExercisePath(const QString& algorithm) const;
    QString runnerRoot() const;

    QComboBox* algorithmPicker_ = nullptr;
    QSpinBox* valueInput_ = nullptr;
    QPushButton* runButton_ = nullptr;
    QPushButton* stepButton_ = nullptr;
    QPushButton* playButton_ = nullptr;
    QPushButton* resetButton_ = nullptr;
    QLabel* statusLabel_ = nullptr;
    CodeEditor* codeEditor_ = nullptr;
    QPlainTextEdit* buildLog_ = nullptr;
    QTabWidget* outputTabs_ = nullptr;
    QSlider* timeline_ = nullptr;
    QListWidget* eventLog_ = nullptr;
    VisualCanvas* canvas_ = nullptr;

    QProcess process_;
    QTimer playbackTimer_;
    ProcessStep processStep_ = ProcessStep::None;
    QString activeRunRoot_;
    QString activeBuildRoot_;
    QByteArray pendingOutput_;
    QByteArray pendingBuildOutput_;
    QString loadedAlgorithm_;
    std::vector<QJsonObject> frames_;
};
