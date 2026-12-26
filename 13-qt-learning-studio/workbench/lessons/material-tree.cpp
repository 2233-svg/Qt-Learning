#include "lesson_qt_trace.hpp"

#include <QApplication>
#include <QSortFilterProxyModel>
#include <QStandardItemModel>
#include <QTreeView>

int main(int argc, char** argv)
{
    QApplication app(argc, argv);
    QStandardItemModel model;
    model.setHorizontalHeaderLabels({"课程资料"});
    auto* chapter = new QStandardItem("Qt 基础");
    chapter->appendRow(new QStandardItem("控件与布局"));
    chapter->appendRow(new QStandardItem("信号与槽"));
    model.appendRow(chapter);

    QSortFilterProxyModel filter;
    filter.setSourceModel(&model);
    filter.setRecursiveFilteringEnabled(true);
    QTreeView tree;
    tree.setObjectName("materialsTree");
    tree.resize(360, 190);
    tree.setModel(&filter);
    tree.expandAll();
    lesson::widget("过滤前：目录下有两个小节", tree);

    filter.setFilterFixedString("布局");
    tree.expandAll();
    lesson::widget("过滤后：匹配的小节仍显示在父目录下", tree);
    lesson::step("过滤后的模型", {{"目录数", lesson::number(filter.rowCount())},
        {"子项数", lesson::number(filter.rowCount(filter.index(0, 0)))}});
}
