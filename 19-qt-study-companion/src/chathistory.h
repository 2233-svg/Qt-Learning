#pragma once

#include <QJsonArray>
#include <QDateTime>
#include <QSqlDatabase>
#include <QVariantList>
#include <functional>
#include <optional>

class QSqlQuery;

namespace ChatHistory
{
struct Page { QVariantList entries; bool hasOlder = false; };
struct ReviewTurn { QString question; QString answer; QDateTime asked; };
constexpr int MaxPins = 8;
void appendContextTurn(QJsonArray &context, const QString &question, const QString &answer,
                       const std::function<bool(const QString &)> &canSummarize);
QJsonArray contextSummary(const QJsonArray &context);
QVariantMap entry(const QSqlQuery &row);
bool ensurePinsTable(QSqlDatabase &database);
bool ensureBranchesTable(QSqlDatabase &database);
QString branchOwner(const QSqlDatabase &database, const QString &key);
QVariantList branches(const QSqlDatabase &database, const QString &owner);
std::optional<QString> fork(QSqlDatabase &database, const QString &owner, const QString &source,
                            qint64 sequence, bool includeSelected, const QString &title);
bool renameBranch(QSqlDatabase &database, const QString &owner, const QString &branch, const QString &title);
bool deleteBranch(QSqlDatabase &database, const QString &owner, const QString &branch);
QVariantList pins(const QSqlDatabase &database, const QString &character);
bool setPinned(QSqlDatabase &database, const QString &character, qint64 sequence, bool pinned);
std::optional<QVariantList> search(const QSqlDatabase &database, const QString &character, const QString &text, int offset);
std::optional<QVariantList> around(const QSqlDatabase &database, const QString &character, qint64 sequence, int radius);
QList<ReviewTurn> reviewTurns(const QSqlDatabase &database, const QString &character, const QDateTime &before);
std::optional<Page> page(const QSqlDatabase &database, const QString &character, int size,
                         std::optional<qint64> before = {});
std::optional<qint64> save(QSqlDatabase &database, const QString &character, const QVariantList &pending,
                          const QJsonArray &context, const QVariantList &request, qint64 removed = -1);
bool clear(QSqlDatabase &database, const QString &character);
}
