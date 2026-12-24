#include "lesson_trace.hpp"
#include "ranker.h"

int main()
{
    const QVector<vault::Document> documents{
        {"qt", "signal", "", "signal slot widgets"},
        {"cpp", "thread", "", "thread future"}};
    const auto results = vault::rankDocuments(documents, "signal");
    for (const auto& result : results)
        lesson::step("查询命中", {{"文档", documents.at(result.documentIndex).title.toStdString()},
            {"得分", std::to_string(result.score)}});
    return results.isEmpty() ? 1 : 0;
}
