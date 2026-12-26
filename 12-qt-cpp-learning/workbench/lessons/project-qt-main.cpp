#include "project_qt.hpp"
#include "mainwindow.h"

#include <QApplication>
#include <QLineEdit>
#include <QPushButton>
#include <QTableView>
#include <QTabWidget>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    lesson::setupProjectFonts();
    MainWindow window;
    auto* tabs = window.findChild<QTabWidget*>();
    if (!tabs || tabs->count() < 3)
        return 1;
    if (app.arguments().contains("--paint")) {
        tabs->setCurrentIndex(2);
        lesson::projectCheck("drawing", tabs->currentIndex() == 2, "打开原项目绘制页",
                             {{"当前页", tabs->tabText(2).toStdString()}});
        lesson::widget("真实原项目绘制页：由 PaintWidget::paintEvent 渲染", window);
        return 0;
    }

    tabs->setCurrentIndex(1);
    auto* page = tabs->currentWidget();
    auto* input = page->findChild<QLineEdit*>();
    auto* add = page->findChild<QPushButton*>();
    const auto* table = page->findChild<QTableView*>();
    if (!input || !add || !table || !table->model())
        return 1;
    lesson::widget("主项目任务表：添加之前", window);
    input->setText("  核对实际表格与模型  ");
    add->click();
    const auto* model = table->model();
    const auto text = model->data(model->index(0, 0)).toString();
    lesson::projectCheck("model", model->rowCount() == 1 && text == "核对实际表格与模型",
        "输入真实进入原项目模型",
        {{"模型行", lesson::number(model->rowCount())}, {"标题", text.toStdString()}});
    lesson::widget("真实任务页：表格由模型更新", window);
}
