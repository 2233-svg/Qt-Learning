#include "lesson_trace.hpp"
#include <QStringListModel>

int main()
{
    QStringListModel messages;
    lesson::step("新会话", {{"消息数", lesson::number(messages.rowCount())}});
    const QStringList transcript{"你好", "你好"};
    for (const auto& text : transcript) {
        const int row = messages.rowCount();
        if (!messages.insertRow(row) || !messages.setData(messages.index(row), text))
            return 1;
        lesson::step("提交一条消息", {{"消息数", lesson::number(messages.rowCount())},
            {"写入的行索引", lesson::number(row)},
            {"展示层读取的内容", messages.data(messages.index(row), Qt::DisplayRole).toString().toStdString()}});
    }
}
