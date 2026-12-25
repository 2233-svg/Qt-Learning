#include "lesson_trace.hpp"
#include "ranker.h"

int main()
{
    const QVector<vault::Document> documents{
        {"qt", "signal", "", "signal slot widgets"},
        {"cpp", "thread", "", "thread future"}};
    const QString query = "signal";
    const auto results = vault::rankDocuments(documents, query);
    lesson::step("查询完成", {{"搜索词", query.toStdString()}, {"命中数", lesson::number(results.size())}});
    qsizetype position = 0;
    for (const auto& result : results) {
        lesson::step("排名 " + std::to_string(++position),
            {{"搜索词", query.toStdString()}, {"文档", documents.at(result.documentIndex).title.toStdString()},
             {"得分", std::to_string(result.score)}});
    }
}
