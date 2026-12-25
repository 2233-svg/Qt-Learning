// 学习目标：观察原排序器在分数相同时按路径排序。
// 动手实验：将两条文档的路径交换，比较第一条。
// 运行前预测：文档输入顺序是否就是同分展示顺序？
// 验收：相同内容同分时，路径 a 在 z 之前。

#include "lesson_trace.hpp"

#include "ranker.h"
int main(){
    const QVector<vault::Document> docs{{"1","Qt","z","signal"},{"2","Qt","a","signal"}};
    for(const auto& hit:vault::rankDocuments(docs,"signal"))
        lesson::step("实际排序",{{"路径",docs[hit.documentIndex].path.toStdString()},{"分数",std::to_string(hit.score)}});
}
