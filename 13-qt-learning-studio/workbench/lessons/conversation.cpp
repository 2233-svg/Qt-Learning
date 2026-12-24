#include "lesson_trace.hpp"
#include <QStringListModel>

int main()
{
    QStringListModel messages;
    lesson::step("新会话", {{"消息数", lesson::number(messages.rowCount())}});
    const int row = messages.rowCount();
    if (!messages.insertRow(row) || !messages.setData(messages.index(row), "你好")) return 1;
    lesson::step("提交消息", {{"消息数", lesson::number(messages.rowCount())},
        {"最后一条", messages.data(messages.index(row), Qt::DisplayRole).toString().toStdString()}});
}
