#include "project_qt.hpp"
#include "mainwindow.h"

#include <QApplication>
#include <QFile>
#include <QJsonDocument>
#include <QLineEdit>
#include <QProcess>
#include <QPushButton>
#include <QTableWidget>
#include <QTemporaryDir>
#include <QTextEdit>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    lesson::setupProjectFonts();
    QTemporaryDir sandbox;
    if (!sandbox.isValid())
        return 1;
    const auto auditPath = sandbox.filePath("audit.jsonl");
    agent::MainWindow window(auditPath);
    const auto* plan = window.findChild<QTableWidget*>("executionPlan");
    auto* run = window.findChild<QPushButton*>("approveRun");
    auto* cancel = window.findChild<QPushButton*>("cancelRun");
    const auto* output = window.findChild<QTextEdit*>("commandOutput");
    auto* workspace = window.findChild<QLineEdit*>("workspace");
    if (!plan || !run || !cancel || !output || !workspace)
        return 1;
    workspace->setText(sandbox.path());

    if (app.arguments().contains("--preview")) {
        const auto* finalItem = plan->rowCount() > 0 ? plan->item(plan->rowCount() - 1, 0) : nullptr;
        const QString last = finalItem ? finalItem->text() : QString{};
        lesson::projectCheck("approval", plan->rowCount() == 3 && last == "summary"
            && run->isEnabled() && !cancel->isEnabled() && !QFile::exists(auditPath),
            "计划预览展示顺序，等待用户执行",
            {{"计划节点", lesson::number(plan->rowCount())}, {"末节点", last.toStdString()}});
        lesson::widget("原项目计划表：预览、执行与取消各自的状态", window);
        return 0;
    }

    QProcess setup;
    setup.setWorkingDirectory(sandbox.path());
    setup.start("git", {"init", "--quiet"});
    if (!setup.waitForFinished(3000) || setup.exitCode() != 0)
        return 1;

    run->click();
    if (app.arguments().contains("--cancel")) {
        const bool cancellable = cancel->isEnabled();
        cancel->click();
        lesson::projectCheck("cancelled", cancellable && !cancel->isEnabled() && run->isEnabled()
            && output->toPlainText().contains("已取消"),
            "中止当前进程并恢复运行按钮", {{"运行可用", lesson::yes(run->isEnabled())}});
        lesson::widget("原项目取消画面：执行已停止", window);
        return 0;
    }

    const bool finished = lesson::waitUntil([&] { return run->isEnabled(); }, 6500);
    QFile audit(auditPath);
    QStringList actions;
    bool exitsOk = true;
    if (audit.open(QIODevice::ReadOnly)) {
        for (const auto& line : audit.readAll().split('\n')) {
            if (line.trimmed().isEmpty())
                continue;
            const auto record = QJsonDocument::fromJson(line).object();
            actions.append(record.value("action").toString());
            exitsOk = exitsOk && record.value("exitCode").toInt(-1) == 0;
        }
    }
    lesson::projectCheck("audit", finished && exitsOk && actions == QStringList{"toolchain", "git", "summary"},
        "固定只读动作依计划执行完毕，审计可回读",
        {{"审计动作", actions.join(" → ").toStdString()}, {"退出均成功", lesson::yes(exitsOk)}});
    lesson::widget("原项目执行结果：命令输出、计划和恢复后的按钮", window);
}
