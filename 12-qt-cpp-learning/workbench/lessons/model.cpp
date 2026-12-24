#include "lesson_trace.hpp"
#include <QStringListModel>

int main()
{
    QStringListModel model({"第一行"});
    lesson::step("插入前", {{"行数", lesson::number(model.rowCount())}});
    const int row = model.rowCount();
    if (!model.insertRow(row) || !model.setData(model.index(row, 0), "第二行")) return 1;
    lesson::step("插入后", {{"行数", lesson::number(model.rowCount())},
        {"新一行", model.data(model.index(row, 0), Qt::DisplayRole).toString().toStdString()}});
}
