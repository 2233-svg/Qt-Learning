#include "git_practice.hpp"
#include "lesson_catalog.hpp"

#include <QApplication>
#include <QComboBox>
#include <QDir>
#include <QElapsedTimer>
#include <QFile>
#include <QFileInfo>
#include <QLabel>
#include <QLineEdit>
#include <QListWidget>
#include <QPlainTextEdit>
#include <QPushButton>
#include <QTemporaryDir>
#include <QTextCursor>
#include <QThread>
#include <QToolButton>
#include <QTreeWidget>
#include <cstdio>

namespace {
bool waitUntilReady(QPushButton* execute)
{
    QElapsedTimer elapsed;
    elapsed.start();
    while (!execute->isEnabled() && elapsed.elapsed() < 12000) {
        QApplication::processEvents();
        QThread::msleep(5);
    }
    return execute->isEnabled();
}

QTreeWidgetItem* commit(QTreeWidget* graph, const QString& subject)
{
    for (int row = 0; row < graph->topLevelItemCount(); ++row) {
        auto* item = graph->topLevelItem(row);
        if (item->text(2) == subject)
            return item;
    }
    return nullptr;
}
} // namespace

int main(int argc, char* argv[])
{
    QApplication app(argc, argv);
    qputenv("LC_ALL", "C");
    const auto seed = courseFile(QStringLiteral("00-git-practice/seed"));
    QDir root(repositoryPath());
    if (!root.mkpath(QStringLiteral(".build")))
        return 1;
    QTemporaryDir sandbox(root.filePath(QStringLiteral(".build/git-practice-test-XXXXXX")));
    if (!sandbox.isValid())
        return 1;

    QString workPath;
    {
        GitPractice practice(sandbox.path(), seed);
        practice.setAttribute(Qt::WA_DontShowOnScreen);
        practice.resize(1200, 760);
        practice.show();
        auto* input = practice.findChild<QLineEdit*>("gitCommand");
        auto* execute = practice.findChild<QPushButton*>("gitExecute");
        auto* graph = practice.findChild<QTreeWidget*>("gitCommitGraph");
        auto* changes = practice.findChild<QTreeWidget*>("gitChangedFiles");
        auto* status = practice.findChild<QPlainTextEdit*>("gitRepositoryStatus");
        auto* output = practice.findChild<QPlainTextEdit*>("gitCommandOutput");
        auto* activity = practice.findChild<QLabel*>("gitActivity");
        auto* chapters = practice.findChild<QComboBox*>("gitChapter");
        auto* examples = practice.findChild<QListWidget*>("gitExamples");
        auto* fill = practice.findChild<QPushButton*>("gitFillCommand");
        auto* sample = practice.findChild<QPlainTextEdit*>("gitSampleCode");
        auto* sampleToggle = practice.findChild<QToolButton*>("gitSampleToggle");
        auto* save = practice.findChild<QPushButton*>("gitSaveSample");
        if (!input || !execute || !graph || !changes || !status || !output || !activity
            || !chapters || !examples || !fill || !sample || !sampleToggle || !save)
            return 2;
        const auto check = [&](bool passed, int line) {
            if (!passed) {
                std::fprintf(stderr, "Git practice check at line %d: %s\n%s\n%s\n", line,
                    activity->text().toUtf8().constData(), status->toPlainText().toUtf8().constData(),
                    output->toPlainText().toUtf8().constData());
            }
            return passed;
        };
        const auto run = [&](const QString& command, int exit = 0) {
            input->setText(command);
            input->returnPressed();
            return waitUntilReady(execute)
                && activity->text().contains(QStringLiteral("退出码 %1 · 仓库状态已更新").arg(exit));
        };
        const auto hasRef = [&](const QString& subject, const QString& ref) {
            const auto* item = commit(graph, subject);
            return item && item->text(3).contains(ref);
        };
        const auto hasChange = [&](const QString& file, const QString& working, const QString& staged) {
            const auto items = changes->findItems(file, Qt::MatchExactly, 0);
            return items.size() == 1 && items.first()->text(1) == working && items.first()->text(2) == staged;
        };

        if (!check(waitUntilReady(execute)
                   && hasRef(QStringLiteral("初始化 Git 练习项目"), "HEAD -> main"), __LINE__))
            return 3;
        const auto sessions = QDir(sandbox.path()).entryList({"session-*"}, QDir::Dirs | QDir::NoDotAndDotDot);
        if (sessions.size() != 1)
            return 4;
        workPath = QDir(sandbox.path()).filePath(sessions.first() + "/work");
        const auto write = [&](const QString& name, const QByteArray& content) {
            QFile file(QDir(workPath).filePath(name));
            return file.open(QIODevice::WriteOnly) && file.write(content) == content.size();
        };

        const auto inspect = chapters->findData("inspect");
        const auto stage = chapters->findData("stage");
        if (inspect < 0 || stage < 0 || !sample->toPlainText().contains("Mini Task Board") || sample->isVisible())
            return 23;
        chapters->setCurrentIndex(stage);
        practice.resize(960, 700);
        QApplication::processEvents();
        const int outputWithEditor = output->height();
        if (!check(sample->isVisible() && outputWithEditor >= output->minimumHeight()
                   && graph->width() > output->width(), __LINE__))
            return 31;
        sampleToggle->click();
        QApplication::processEvents();
        if (!check(!sample->isVisible() && output->height() > outputWithEditor, __LINE__))
            return 32;
        sampleToggle->click();
        const auto beforeFill = output->toPlainText();
        fill->click();
        if (!check(input->text() == "git diff -- src/main.cpp" && output->toPlainText() == beforeFill, __LINE__))
            return 24;
        auto cursor = sample->textCursor();
        cursor.movePosition(QTextCursor::End);
        cursor.insertText("// From the workbench editor\n");
        sampleToggle->click();
        sampleToggle->click();
        if (!check(sample->document()->isModified() && sample->toPlainText().contains("From the workbench editor"), __LINE__))
            return 33;
        save->click();
        if (!check(waitUntilReady(execute) && hasChange("src/main.cpp", QStringLiteral("修改"), QStringLiteral("—")), __LINE__))
            return 25;
        input->returnPressed();
        if (!check(waitUntilReady(execute) && examples->item(0)->checkState() == Qt::Checked
                   && output->toPlainText().contains("+// From the workbench editor"), __LINE__))
            return 26;
        examples->item(1)->setCheckState(Qt::Checked);
        chapters->setCurrentIndex(inspect);
        if (!check(examples->item(0)->text() == "git status --short --branch" && examples->item(0)->checkState() == Qt::Unchecked
                   && hasChange("src/main.cpp", QStringLiteral("修改"), QStringLiteral("—")), __LINE__))
            return 27;
        chapters->setCurrentIndex(stage);
        if (!check(examples->item(0)->checkState() == Qt::Checked && examples->item(1)->checkState() == Qt::Checked
                   && run("git restore -- src/main.cpp") && !sample->toPlainText().contains("From the workbench editor"), __LINE__))
            return 28;

        if (!check(run("git switch -c feature") && hasRef(QStringLiteral("初始化 Git 练习项目"), "HEAD -> feature"), __LINE__))
            return 5;
        if (!run("git branch -avv"))
            return 29;
        const auto local = output->document()->find("feature ", output->document()->find("> git branch -avv"));
        const auto remote = output->document()->find("remotes/origin/main");
        if (!check(!local.isNull() && !remote.isNull() && !output->toPlainText().contains(QChar(0x1b))
            && local.charFormat().foreground() != remote.charFormat().foreground(), __LINE__))
            return 30;
        if (!write("note space.txt", "feature\n"))
            return 6;
        if (!check(run("git status") && status->toPlainText().contains("note space.txt")
                   && hasChange("note space.txt", QStringLiteral("未跟踪"), QStringLiteral("—")), __LINE__))
            return 7;
        if (!check(run("git add -- 'note space.txt'") && status->toPlainText().contains("new file:")
                   && hasChange("note space.txt", QStringLiteral("—"), QStringLiteral("新增")), __LINE__))
            return 8;
        if (!check(run("git restore --staged -- 'note space.txt'")
                   && hasChange("note space.txt", QStringLiteral("未跟踪"), QStringLiteral("—"))
                   && run("git add -- 'note space.txt'"), __LINE__))
            return 21;
        if (!check(run(QStringLiteral("git commit -m \"分支提交 含空格\""))
                   && hasRef(QStringLiteral("分支提交 含空格"), "HEAD -> feature")
                   && changes->topLevelItemCount() == 0, __LINE__))
            return 9;
        if (!check(run("git switch main"), __LINE__) || !write("note space.txt", "main\n"))
            return 10;
        if (!check(run("git add -- \"note space.txt\"") && run("git commit -m 'main update'"), __LINE__))
            return 11;
        if (!check(hasRef(QStringLiteral("分支提交 含空格"), "feature") && hasRef("main update", "HEAD -> main"), __LINE__))
            return 12;
        if (!check(run("git merge feature", 1) && status->toPlainText().contains("both added:")
                   && hasChange("note space.txt", QStringLiteral("冲突"), QStringLiteral("未合并")), __LINE__))
            return 13;
        if (!check(run("git checkout --theirs -- 'note space.txt'") && run("git add -- 'note space.txt'")
                   && run("git commit -m 'merge result'") && hasRef("merge result", "HEAD -> main"), __LINE__))
            return 14;
        bool hasMergeEdge = false;
        for (int row = 0; row < graph->topLevelItemCount(); ++row) {
            const auto lane = graph->topLevelItem(row)->text(0);
            hasMergeEdge |= lane.contains('\\') || lane.contains('/');
        }
        if (!check(hasMergeEdge && run("git push") && hasRef("merge result", "origin/main"), __LINE__))
            return 15;
        if (!check(run("git switch --detach HEAD^2") && hasRef(QStringLiteral("分支提交 含空格"), "HEAD"), __LINE__))
            return 16;
        if (!check(run("git switch main") && hasRef("merge result", "HEAD -> main"), __LINE__))
            return 17;
        if (!check(run(QStringLiteral("git mv 'note space.txt' '新 名称.txt'"))
                   && hasChange(QStringLiteral("note space.txt → 新 名称.txt"), QStringLiteral("—"), QStringLiteral("重命名"))
                   && run("git reset --hard HEAD") && changes->topLevelItemCount() == 0, __LINE__))
            return 22;
    }

    GitPractice reopened(sandbox.path(), seed);
    auto* execute = reopened.findChild<QPushButton*>("gitExecute");
    auto* graph = reopened.findChild<QTreeWidget*>("gitCommitGraph");
    auto* chapter = reopened.findChild<QComboBox*>("gitChapter");
    auto* examples = reopened.findChild<QListWidget*>("gitExamples");
    if (!waitUntilReady(execute) || !commit(graph, "merge result") || !QFileInfo::exists(workPath)
        || chapter->currentData().toString() != "stage" || examples->item(0)->checkState() != Qt::Checked
        || examples->item(1)->checkState() != Qt::Checked)
        return 18;
    // 损坏的练习仓库不能让 Git 回退到外层主仓库。
    if (!QDir(workPath).rename(".git", "git-directory-backup"))
        return 19;
    reopened.findChild<QLineEdit*>("gitCommand")->setText("git status");
    execute->click();
    auto* activity = reopened.findChild<QLabel*>("gitActivity");
    auto* output = reopened.findChild<QPlainTextEdit*>("gitCommandOutput");
    if (!waitUntilReady(execute) || !activity->text().contains(QStringLiteral("退出码 128"))
        || !output->toPlainText().contains("not a git repository"))
        return 20;
    return 0;
}
