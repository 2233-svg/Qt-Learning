#pragma once

#include <QJsonArray>
#include <QSqlDatabase>
#include <QVariantList>
#include <optional>

class QSqlQuery;

namespace ChatHistory
{
struct Page { QVariantList entries; bool hasOlder = false; };
QVariantMap entry(const QSqlQuery &row);
std::optional<Page> page(const QSqlDatabase &database, const QString &character, int size,
                         std::optional<qint64> before = {});
std::optional<qint64> save(QSqlDatabase &database, const QString &character, const QVariantList &pending,
                          const QJsonArray &context, const QVariantList &request, qint64 removed = -1);
bool clear(QSqlDatabase &database, const QString &character);
}
