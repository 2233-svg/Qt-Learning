// 学习目标：过滤后将 proxy 索引映射回源模型，再修改数据。
// 动手实验：把 query 改成 C++，比较代理行 0 指向源模型哪行。
// 运行前预测：过滤后的第 0 行总是源模型第 0 行吗？
// 验收：默认 Qt 的源行号为 1，源模型仍有 3 行。

#include "lesson_trace.hpp"

#include <QCoreApplication>
#include <QStringListModel>
#include <QSortFilterProxyModel>
int main(int argc,char** argv){
    QCoreApplication app(argc,argv);QStringListModel source({"C++","Qt","SQL"});
    QSortFilterProxyModel proxy;proxy.setSourceModel(&source);const QString query="Qt";
    proxy.setFilterFixedString(query);
    const auto index=proxy.mapToSource(proxy.index(0,0));
    lesson::step("代理到源模型",{{"源行数",lesson::number(source.rowCount())},
        {"过滤行数",lesson::number(proxy.rowCount())},{"源行号",lesson::number(index.row())}});
}
