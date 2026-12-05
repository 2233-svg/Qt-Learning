#include "ranker.h"
#include <cstdlib>
#include <iostream>
namespace {
void check(bool condition, const char* message) {
    if (!condition) { std::cerr << "FAIL: " << message << '\n'; std::exit(1); }
}
}
int main()
{
    using namespace vault;
    const QVector<Document> docs = {
        {"1", "Qt Model View", "a.md", "Qt model view keeps the interface responsive"},
        {"2", "Cooking notes", "b.md", "A recipe with lentils and herbs"},
        {"3", "Qt networking", "c.md", "TCP frames and Qt network timeouts"}
    };
    check(tokenize(QStringLiteral("Qt网络 Qt 6")).size() >= 3,
          "tokenizer handles Latin and Unicode terms");
    const auto results = rankDocuments(docs, QStringLiteral("Qt model"), 10);
    check(results.size() == 2, "only documents with query terms are returned");
    check(results.first().documentIndex == 0, "best matching document ranks first");
    check(results.first().score > results.last().score, "scores are ordered");
    check(rankDocuments(docs, QStringLiteral("   ")).isEmpty(), "blank query is empty");
    check(rankDocuments(docs, QStringLiteral("Qt"), 1).size() == 1, "top-K limit is applied");
    check(rankDocuments({}, QStringLiteral("Qt")).isEmpty(), "empty corpus is safe");
    std::cout << "All vault ranking checks passed\n";
}
