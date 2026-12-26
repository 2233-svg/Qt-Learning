#include "project_qt.hpp"
#include "task_model.hpp"
#include "worker.hpp"

#include <QApplication>
#include <QTableView>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    lesson::setupProjectFonts();
    TaskModel model;
    ImportController imports;
    QTableView table;
    table.setWindowTitle("Qt 桌面项目 · 后台导入的真实模型");
    table.resize(660, 290);
    table.setModel(&model);

    const bool cancelAfterFirst = app.arguments().contains("--cancel");
    bool uiThread = true;
    bool cancelled = false;
    QObject::connect(&imports, &ImportController::item, &model, [&](const QString& title) {
        uiThread = uiThread && QThread::currentThread() == app.thread();
        model.append(title);
        if (cancelAfterFirst)
            imports.cancel();
    });
    QObject::connect(&imports, &ImportController::completed, &model, [&](bool stopped) {
        cancelled = stopped;
    });
    const QStringList titles{"日志分析", "整理任务", "更新状态", "验证导入"};
    const bool started = imports.start(titles);
    const bool finished = lesson::waitUntil([&] { return !imports.busy(); });
    const auto rows = model.rowCount();
    if (cancelAfterFirst) {
        lesson::projectCheck("cancel", started && finished && cancelled && rows > 0 && rows < titles.size() && uiThread,
            "取消只保留已送达行，线程收尾后离开忙碌状态",
            {{"保留行数", lesson::number(rows)}, {"工作线程已停止", lesson::yes(finished)}});
    } else {
        lesson::projectCheck("worker", started && finished && !cancelled && rows == titles.size() && uiThread,
            "后台读取的结果全部在 GUI 线程写入模型",
            {{"实际行数", lesson::number(rows)}, {"模型更新在 GUI 线程", lesson::yes(uiThread)}});
    }
    lesson::widget("真实 TaskModel 已收到的任务行", table);
}
