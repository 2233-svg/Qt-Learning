#pragma once
#include <QVector>
#include <QString>
#include <QStringList>
namespace vault {
struct Document { QString id; QString title; QString path; QString body; };
struct SearchResult { int documentIndex = -1; double score = 0.0; };
QStringList tokenize(const QString& text);
QVector<SearchResult> rankDocuments(const QVector<Document>& documents,
                                    const QString& query, int limit = 10);
}
