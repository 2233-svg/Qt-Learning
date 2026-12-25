// 学习目标：调用真实排序器，比较空查询、重复词和 top K。
// 动手实验：将 limit 改为 0 或 2，对照返回个数。
// 运行前预测：查询同一个词两次会重复返回同一文档吗？
// 验收：空查询为 0；重复词去重；默认只返回前 1 条。

#include "lesson_trace.hpp"

#include "ranker.h"
int main(){
    const QVector<vault::Document> docs{{"1","Qt","a","signal"},{"2","C++","b","signal"}};
    const int limit=1;
    for(const QString query:{QString(""),QString("signal"),QString("signal signal")}){
        const auto result=vault::rankDocuments(docs,query,limit);
        lesson::step("检索边界",{{"查询",query.toStdString()},{"结果数",lesson::number(result.size())}});
    }
}
