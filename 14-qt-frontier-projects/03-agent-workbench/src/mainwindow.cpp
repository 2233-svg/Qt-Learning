#include "mainwindow.h"
#include <QDateTime>
#include <QDir>
#include <QFile>
#include <QFileDialog>
#include <QFileInfo>
#include <QHeaderView>
#include <QJsonDocument>
#include <QJsonObject>
#include <QLabel>
#include <QLineEdit>
#include <QMessageBox>
#include <QPushButton>
#include <QStandardPaths>
#include <QTableWidget>
#include <QTextEdit>
#include <QVBoxLayout>
#include <QHBoxLayout>
#include <QTimer>
#include <utility>
namespace agent {
MainWindow::MainWindow(QWidget* parent)
    : MainWindow(QStandardPaths::writableLocation(QStandardPaths::AppLocalDataLocation)
                 + QStringLiteral("/audit.jsonl"), parent)
{
}
MainWindow::MainWindow(QString auditPath, QWidget* parent) : QWidget(parent), m_auditPath(std::move(auditPath))
{
    setWindowTitle(QStringLiteral("Agent Workbench · 可审批工作流")); resize(980, 690);
    setStyleSheet("QWidget { background:#111722; color:#e6edf7; font-family:'Microsoft YaHei UI'; }"
                  "QLineEdit,QTableWidget,QTextEdit { background:#171f2c; border:1px solid #2e3c50; border-radius:7px; padding:7px; }"
                  "QPushButton { background:#26364d; border:1px solid #374c69; border-radius:7px; padding:9px 13px; }"
                  "QPushButton:hover { background:#344a66; }");
    auto* root = new QVBoxLayout(this);
    auto* title = new QLabel(QStringLiteral("AGENT WORKBENCH  /  可审批的本地工作流"));
    title->setStyleSheet("font-size:21px; font-weight:700; color:#c6a5ff;");
    auto* note = new QLabel(QStringLiteral("先预览，再显式执行。MVP 仅允许固定只读诊断命令；不调用 Shell，不自动联网。"));
    note->setStyleSheet("color:#9aa8bd; padding-bottom:8px;");
    root->addWidget(title); root->addWidget(note);
    auto* pathRow = new QHBoxLayout; m_workspace = new QLineEdit(QDir::currentPath());
    m_workspace->setObjectName("workspace");
    auto* browse = new QPushButton(QStringLiteral("选择工作区"));
    pathRow->addWidget(new QLabel(QStringLiteral("工作目录")));
    pathRow->addWidget(m_workspace, 1); pathRow->addWidget(browse); root->addLayout(pathRow);
    m_table = new QTableWidget(this); m_table->setColumnCount(4);
    m_table->setObjectName("executionPlan");
    m_table->setHorizontalHeaderLabels({QStringLiteral("Action ID"), QStringLiteral("步骤"),
        QStringLiteral("依赖"), QStringLiteral("优先级")});
    m_table->horizontalHeader()->setStretchLastSection(true);
    m_table->setEditTriggers(QAbstractItemView::NoEditTriggers);
    m_table->setSelectionMode(QAbstractItemView::NoSelection); root->addWidget(m_table, 1);
    auto* actions = new QHBoxLayout; auto* preview = new QPushButton(QStringLiteral("预览执行计划"));
    m_runButton = new QPushButton(QStringLiteral("运行只读诊断"));
    m_cancelButton = new QPushButton(QStringLiteral("取消")); m_cancelButton->setEnabled(false);
    m_runButton->setObjectName("approveRun");
    m_cancelButton->setObjectName("cancelRun");
    actions->addWidget(preview); actions->addStretch(); actions->addWidget(m_runButton);
    actions->addWidget(m_cancelButton); root->addLayout(actions);
    m_output = new QTextEdit(this); m_output->setReadOnly(true);
    m_output->setObjectName("commandOutput");
    m_output->setMaximumHeight(210); root->addWidget(m_output);
    appendOutput(QStringLiteral("默认流程只读取工具链版本和 Git 状态；不会修改工作区。"));
    connect(browse, &QPushButton::clicked, this, [this] { chooseWorkspace(); });
    connect(preview, &QPushButton::clicked, this, [this] { previewPlan(); });
    connect(m_runButton, &QPushButton::clicked, this, [this] { startRun(); });
    connect(m_cancelButton, &QPushButton::clicked, this, [this] { cancelRun(); });
    m_timeout.setSingleShot(true);
    connect(&m_timeout, &QTimer::timeout, this, [this] {
        if (!m_running || m_process.state() == QProcess::NotRunning) return;
        m_timedOut = true; appendOutput(QStringLiteral("%1 超时，正在终止…").arg(m_currentAction));
        m_process.kill();
    });
    connect(&m_process, qOverload<int, QProcess::ExitStatus>(&QProcess::finished),
            this, [this](int exitCode, QProcess::ExitStatus) {
        m_timeout.stop();
        appendOutput(QString::fromLocal8Bit(m_process.readAllStandardOutput()));
        appendOutput(QString::fromLocal8Bit(m_process.readAllStandardError()));
        if (!m_running) return;
        writeAudit(m_currentAction, m_timedOut ? -2 : exitCode);
        m_timedOut = false; ++m_next;
        QTimer::singleShot(0, this, [this] { runNext(); });
    });
    connect(&m_process, &QProcess::errorOccurred, this, [this](QProcess::ProcessError error) {
        if (!m_running || error != QProcess::FailedToStart) return;
        m_timeout.stop(); appendOutput(QStringLiteral("命令无法启动：%1").arg(m_process.errorString()));
        writeAudit(m_currentAction, -1); ++m_next;
        QTimer::singleShot(0, this, [this] { runNext(); });
    });
    previewPlan();
}
void MainWindow::chooseWorkspace()
{
    const QString selected = QFileDialog::getExistingDirectory(
        this, QStringLiteral("选择工作区"), m_workspace->text());
    if (!selected.isEmpty()) m_workspace->setText(QFileInfo(selected).canonicalFilePath());
}
void MainWindow::previewPlan()
{
    const PlanResult plan = planWorkflow(demoWorkflow()); m_table->setRowCount(0);
    if (!plan) { appendOutput(QStringLiteral("计划无效：") + QString::fromStdString(plan.error)); return; }
    m_order = plan.ordered;
    for (std::size_t row = 0; row < m_order.size(); ++row) {
        const WorkflowNode& node = m_order[row]; m_table->insertRow(int(row));
        m_table->setItem(int(row), 0, new QTableWidgetItem(QString::fromStdString(node.id)));
        m_table->setItem(int(row), 1, new QTableWidgetItem(QString::fromStdString(node.label)));
        QStringList dependencies;
        for (const auto& dependency : node.dependencies)
            dependencies.append(QString::fromStdString(dependency));
        m_table->setItem(int(row), 2, new QTableWidgetItem(dependencies.join(QStringLiteral(", "))));
        m_table->setItem(int(row), 3, new QTableWidgetItem(QString::number(node.priority)));
    }
    m_table->resizeColumnsToContents();
}
void MainWindow::startRun()
{
    if (m_running) return;
    const QString workspace = QFileInfo(m_workspace->text()).canonicalFilePath();
    if (workspace.isEmpty() || !QFileInfo(workspace).isDir()) {
        QMessageBox::warning(this, QStringLiteral("工作区无效"), QStringLiteral("请选择存在的目录."));
        return;
    }
    const PlanResult plan = planWorkflow(demoWorkflow());
    if (!plan) { QMessageBox::critical(this, QStringLiteral("计划无效"), QString::fromStdString(plan.error)); return; }
    m_order = plan.ordered; m_next = 0; m_running = true; m_workspace->setText(workspace);
    m_runButton->setEnabled(false); m_cancelButton->setEnabled(true);
    appendOutput(QStringLiteral("执行已由用户启动；工作区：%1").arg(workspace)); runNext();
}
void MainWindow::runNext()
{
    if (!m_running) return;
    if (m_next >= m_order.size()) {
        m_running = false; m_runButton->setEnabled(true); m_cancelButton->setEnabled(false);
        appendOutput(QStringLiteral("工作流完成。")); return;
    }
    const WorkflowNode& node = m_order.at(m_next);
    m_currentAction = QString::fromStdString(node.id);
    appendOutput(QStringLiteral("运行：%1").arg(QString::fromStdString(node.label)));
    if (node.id == "toolchain") {
        m_process.setWorkingDirectory(m_workspace->text());
        m_process.start(QStringLiteral("cmake"), {QStringLiteral("--version")});
    } else if (node.id == "git") {
        m_process.setWorkingDirectory(m_workspace->text());
        m_process.start(QStringLiteral("git"), {QStringLiteral("status"), QStringLiteral("--short")});
    } else {
        appendOutput(QStringLiteral("本地摘要：两个只读检查步骤已按计划执行。"));
        writeAudit(QString::fromStdString(node.id), 0); ++m_next;
        QTimer::singleShot(0, this, [this] { runNext(); }); return;
    }
    m_timeout.start(8000);
}
void MainWindow::cancelRun()
{
    if (!m_running) return;
    m_running = false; m_timeout.stop();
    if (m_process.state() != QProcess::NotRunning) {
        writeAudit(m_currentAction, -3); m_process.kill();
    }
    m_runButton->setEnabled(true); m_cancelButton->setEnabled(false);
    appendOutput(QStringLiteral("已取消工作流。"));
}
void MainWindow::appendOutput(const QString& text)
{
    if (!text.isEmpty()) m_output->append(text.trimmed());
}
void MainWindow::writeAudit(const QString& actionId, int exitCode)
{
    const QString dataDir = QFileInfo(m_auditPath).absolutePath();
    if (!QDir().mkpath(dataDir)) return;
    QFile file(m_auditPath);
    if (!file.open(QIODevice::WriteOnly | QIODevice::Append)) return;
    QJsonObject record;
    record.insert(QStringLiteral("time"), QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs));
    record.insert(QStringLiteral("action"), actionId);
    record.insert(QStringLiteral("exitCode"), exitCode);
    file.write(QJsonDocument(record).toJson(QJsonDocument::Compact)); file.write("\n");
}
}
