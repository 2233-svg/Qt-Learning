#pragma once
#include "workflow.h"
#include <QProcess>
#include <QTimer>
#include <QWidget>
#include <vector>
class QLineEdit;
class QPushButton;
class QTableWidget;
class QTextEdit;
namespace agent {
class MainWindow final : public QWidget {
public:
    explicit MainWindow(QWidget* parent = nullptr);
    explicit MainWindow(QString auditPath, QWidget* parent = nullptr);
private:
    void chooseWorkspace();
    void previewPlan();
    void startRun();
    void runNext();
    void cancelRun();
    void appendOutput(const QString& text);
    void writeAudit(const QString& actionId, int exitCode);
    QLineEdit* m_workspace = nullptr;
    QTableWidget* m_table = nullptr;
    QTextEdit* m_output = nullptr;
    QPushButton* m_runButton = nullptr;
    QPushButton* m_cancelButton = nullptr;
    QProcess m_process;
    QTimer m_timeout;
    std::vector<WorkflowNode> m_order;
    std::size_t m_next = 0;
    QString m_currentAction;
    QString m_auditPath;
    bool m_running = false;
    bool m_timedOut = false;
};
}
