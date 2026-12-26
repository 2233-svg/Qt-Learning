#include "lesson_qt_trace.hpp"

#include <QApplication>
#include <QListView>
#include <QStringListModel>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    QStringListModel model({"第一行"});
    QListView view;
    view.setObjectName("lessonList");
    view.setModel(&model);
    view.resize(310, 150);
    lesson::widget("插入前：列表显示一行", view);
    lesson::step("插入前", {{"行数", lesson::number(model.rowCount())}});
    const int row = model.rowCount();
    if (!model.insertRow(row) || !model.setData(model.index(row, 0), "第二行"))
        return 1;
    lesson::widget("插入后：模型通知视图显示第二行", view);
    lesson::step("插入后", {{"行数", lesson::number(model.rowCount())},
        {"新一行", model.data(model.index(row, 0), Qt::DisplayRole).toString().toStdString()}});
}
