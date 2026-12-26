#include "project_qt.hpp"
#include "mainwindow.h"

#include <QApplication>
#include <QPushButton>
#include <QTableView>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    lesson::setupProjectFonts();
    orbit::MainWindow window;
    const auto* table = window.findChild<QTableView*>();
    auto* toggle = window.findChild<QPushButton*>();
    if (!table || !table->model() || !toggle)
        return 1;

    const bool sampled = lesson::waitUntil([&] { return table->model()->rowCount() >= 2; });
    toggle->click();
    const int pausedRows = table->model()->rowCount();
    const bool changedWhilePaused = lesson::waitUntil([&] { return table->model()->rowCount() != pausedRows; }, 600);
    lesson::projectCheck("paused", sampled && !changedWhilePaused, "暂停后定时器不再推入记录",
        {{"暂停时行数", lesson::number(pausedRows)}, {"行数仍变化", lesson::yes(changedWhilePaused)}});
    lesson::widget("原项目暂停画面：表格和曲线停在同一批数据", window);
    toggle->click();
    const bool resumed = lesson::waitUntil([&] { return table->model()->rowCount() > pausedRows; });
    lesson::projectCheck("resumed", resumed, "恢复后模型继续插入记录",
        {{"恢复后行数", lesson::number(table->model()->rowCount())}});
    lesson::widget("原项目恢复画面：继续采集新增记录", window);
}
