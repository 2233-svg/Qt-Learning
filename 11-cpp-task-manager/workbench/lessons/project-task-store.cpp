#include "project_qt.hpp"
#include "task_store.hpp"

#include <QApplication>
#include <QTableWidget>
#include <QTemporaryDir>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    lesson::setupProjectFonts();
    QTemporaryDir sandbox;
    if (!sandbox.isValid())
        return 1;
    const auto file = std::filesystem::path(sandbox.filePath("tasks.db").toStdU16String());
    unsigned long long retainedId = 0;
    {
        task_manager::TaskStore tasks(file);
        tasks.add("整理工作目录");
        retainedId = tasks.add("复习 C++ \"RAII\"");
        tasks.mark_done(retainedId);
        tasks.remove(1);
    }
    task_manager::TaskStore reopened(file);
    const bool retained = reopened.tasks().size() == 1 && reopened.tasks().front().id == retainedId
        && reopened.tasks().front().done && reopened.tasks().front().title == "复习 C++ \"RAII\"";

    if (app.arguments().contains("--guard")) {
        bool rejected = false;
        try { reopened.add("bad\nrow"); } catch (const std::invalid_argument&) { rejected = true; }
        task_manager::TaskStore again(file);
        lesson::projectCheck("guarded", retained && rejected && again.tasks().size() == 1,
            "非法标题拒绝后，旧任务仍可重新加载",
            {{"重新加载条目", lesson::number(again.tasks().size())}, {"拒绝非法标题", lesson::yes(rejected)}});
    } else {
        lesson::projectCheck("reopened", retained, "重新打开真实文件后，稳定 ID、完成状态和引号文本全在",
            {{"重新加载条目", lesson::number(reopened.tasks().size())}, {"保留的 ID", lesson::number(retainedId)}});
    }

    QTableWidget table(int(reopened.tasks().size()), 3);
    table.setWindowTitle("任务文件 · 重新打开后的内容");
    table.setHorizontalHeaderLabels({"ID", "状态", "标题"});
    table.resize(650, 230);
    table.setColumnWidth(2, 335);
    int row = 0;
    for (const auto& task : reopened.tasks()) {
        table.setItem(row, 0, new QTableWidgetItem(QString::number(task.id)));
        table.setItem(row, 1, new QTableWidgetItem(task.done ? "已完成" : "待办"));
        table.setItem(row++, 2, new QTableWidgetItem(QString::fromStdString(task.title)));
    }
    lesson::widget("真实文件回读：保留一条完成任务", table);
}
