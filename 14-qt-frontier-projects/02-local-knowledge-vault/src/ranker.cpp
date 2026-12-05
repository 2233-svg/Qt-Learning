#include "ranker.h"
#include <QHash>
#include <QRegularExpression>
#include <QSet>
#include <algorithm>
#include <cmath>
namespace vault {
QStringList tokenize(const QString& text)
{
    static const QRegularExpression words(
        QStringLiteral("[\\p{L}\\p{N}_]+"),
        QRegularExpression::UseUnicodePropertiesOption);
    QStringList result;
    auto it = words.globalMatch(text.toCaseFolded());
    while (it.hasNext()) result.append(it.next().captured());
    return result;
}
QVector<SearchResult> rankDocuments(const QVector<Document>& documents,
                                    const QString& query, int limit)
{
    QVector<SearchResult> results;
    if (documents.isEmpty() || limit <= 0) return results;
    const QStringList queryWords = tokenize(query);
    if (queryWords.isEmpty()) return results;
    QSet<QString> queryTerms;
    for (const QString& word : queryWords) queryTerms.insert(word);
    QVector<QHash<QString, int>> termFrequencies;
    termFrequencies.reserve(documents.size());
    QHash<QString, int> documentFrequency;
    QVector<int> lengths;
    lengths.reserve(documents.size());
    qint64 totalLength = 0;
    for (const Document& document : documents) {
        const QStringList words = tokenize(document.title + QLatin1Char(' ') + document.body);
        QHash<QString, int> frequencies;
        QSet<QString> seen;
        for (const QString& word : words) {
            ++frequencies[word];
            if (!seen.contains(word)) { ++documentFrequency[word]; seen.insert(word); }
        }
        termFrequencies.append(std::move(frequencies));
        lengths.append(words.size());
        totalLength += words.size();
    }
    const double averageLength = double(totalLength) / documents.size();
    constexpr double k1 = 1.2;
    constexpr double b = 0.75;
    for (int i = 0; i < documents.size(); ++i) {
        double score = 0.0;
        for (const QString& term : queryTerms) {
            const int tf = termFrequencies.at(i).value(term, 0);
            if (tf == 0) continue;
            const int df = documentFrequency.value(term, 0);
            const double idf = std::log(1.0 + (documents.size() - df + 0.5) / (df + 0.5));
            const double lengthNorm = averageLength > 0.0
                ? 1.0 - b + b * lengths.at(i) / averageLength : 1.0;
            score += idf * (tf * (k1 + 1.0)) / (tf + k1 * lengthNorm);
        }
        if (score > 0.0) results.append({i, score});
    }
    std::stable_sort(results.begin(), results.end(),
        [&documents](const SearchResult& left, const SearchResult& right) {
            if (std::abs(left.score - right.score) > 1e-12) return left.score > right.score;
            return documents.at(left.documentIndex).path < documents.at(right.documentIndex).path;
        });
    if (results.size() > limit) results.resize(limit);
    return results;
}
}
