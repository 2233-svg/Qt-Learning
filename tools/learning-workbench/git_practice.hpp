#pragma once

#include <QProcess>
#include <QTimer>
#include <QWidget>
#include <memory>

class QComboBox;
class QAction;
class QLabel;
class QLineEdit;
class QListWidget;
class QPlainTextEdit;
class QPushButton;
class QTemporaryDir;
class QToolButton;
class QTreeWidget;

class GitPractice final : public QWidget {
public:
    GitPractice(const QString& sessionsPath, const QString& seedPath, QWidget* parent = nullptr);
    ~GitPractice() override;

private:
    enum class Operation { Idle, Setup, Command, Status, Changes, Graph };

    void resume();
    void newSession();
    void setupNext();
    void submit();
    void refresh();
    void start(Operation operation, const QStringList& arguments);
    void finished(int code, bool started);
    void showChanges(const QByteArray& status);
    void showGraph(const QString& log);
    void setIdle();
    void showChapter();
    void fillCommand();
    void saveProgress();
    void restoreChapter();
    void checkCommand(int exitCode);
    void reloadSample();
    void saveSample();
    void setSampleExpanded(bool expanded);
    void updateSampleControls();
    void setActivity(const QString& text, const QColor& color);
    QString samplePath() const;
    QString progressPath() const;
    QString workPath() const;

    QString sessionsPath_;
    QString seedPath_;
    QString sessionPath_;
    QString gitPath_;
    std::unique_ptr<QTemporaryDir> newSession_;
    QList<QStringList> setupCommands_;
    QProcess process_;
    QTimer timeout_;
    Operation operation_ = Operation::Idle;
    QString result_;
    QString refreshError_;
    QStringList submittedCommand_;
    QByteArray sampleBytes_;
    bool sampleAvailable_ = false;
    bool focusCommand_ = false;
    bool commandFailed_ = false;

    QComboBox* chapter_ = nullptr;
    QLabel* chapterIntro_ = nullptr;
    QListWidget* examples_ = nullptr;
    QLabel* exampleHint_ = nullptr;
    QPushButton* fill_ = nullptr;
    QPlainTextEdit* sample_ = nullptr;
    QToolButton* sampleToggle_ = nullptr;
    QPushButton* reloadSample_ = nullptr;
    QPushButton* saveSample_ = nullptr;
    QLineEdit* command_ = nullptr;
    QPushButton* execute_ = nullptr;
    QPushButton* stop_ = nullptr;
    QAction* newButton_ = nullptr;
    QAction* openFolder_ = nullptr;
    QAction* refreshButton_ = nullptr;
    QLabel* path_ = nullptr;
    QLabel* activity_ = nullptr;
    QLabel* graphHeading_ = nullptr;
    QLabel* changesHeading_ = nullptr;
    QPlainTextEdit* output_ = nullptr;
    QPlainTextEdit* status_ = nullptr;
    QTreeWidget* graph_ = nullptr;
    QTreeWidget* changes_ = nullptr;
};
