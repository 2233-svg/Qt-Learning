#pragma once

#include <QJsonArray>
#include <QDateTime>
#include <QSqlDatabase>
#include <QVariantList>
#include <optional>

class QSqlQuery;

namespace ChatHistory
{
struct Page { QVariantList entries; bool hasOlder = false; };
struct ReviewTurn { QString question; QString answer; QDateTime asked; };
QVariantMap entry(const QSqlQuery &row);
QList<ReviewTurn> reviewTurns(const QSqlDatabase &database, const QString &character, const QDateTime &before);
std::optional<Page> page(const QSqlDatabase &database, const QString &character, int size,
                         std::optional<qint64> before = {});
std::optional<qint64> save(QSqlDatabase &database, const QString &character, const QVariantList &pending,
                          const QJsonArray &context, const QVariantList &request, qint64 removed = -1);
bool clear(QSqlDatabase &database, const QString &character);
}
