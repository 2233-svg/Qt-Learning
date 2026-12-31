#include "chathistory.h"
#include "chatdatabasebackup.h"

#include <QDateTime>
#include <QJsonDocument>
#include <QSqlError>
#include <QSqlQuery>
#include <QSqlRecord>

namespace
{
bool run(const QSqlDatabase &database, const QString &statement, const QVariantList &parameters)
{
    QSqlQuery query(database);
    if (!query.prepare(statement))
        return false;
    for (const auto &value : parameters)
        query.addBindValue(value);
    return query.exec();
}
}

QVariantMap ChatHistory::entry(const QSqlQuery &row)
{
    QVariantMap message{{QStringLiteral("sequence"), row.value(0)}, {QStringLiteral("kind"), row.value(1)},
                        {QStringLiteral("text"), row.value(2)}, {QStringLiteral("time"), row.value(4)}};
    const auto reasoning = row.value(3).toString();
    if (!reasoning.isEmpty())
        message.insert(QStringLiteral("reasoning"), reasoning);
    const auto evidence = QJsonDocument::fromJson(row.value(5).toByteArray()).array();
    if (!evidence.isEmpty())
        message.insert(QStringLiteral("evidence"), evidence.toVariantList());
    return message;
}

std::optional<ChatHistory::Page> ChatHistory::page(const QSqlDatabase &database, const QString &character, int size,
                                                  std::optional<qint64> before)
{
    QSqlQuery query(database);
    const bool hasEvidence = database.record(QStringLiteral("chat_messages")).contains(QStringLiteral("evidence_json"));
    const QString statement = QStringLiteral("SELECT sequence,kind,text,reasoning,created_at,%1 FROM chat_messages WHERE character_id=?")
        .arg(hasEvidence ? QStringLiteral("evidence_json") : QStringLiteral("'[]'"))
        + (before ? QStringLiteral(" AND sequence<?") : QString()) + QStringLiteral(" ORDER BY sequence DESC LIMIT ?");
    if (!database.isOpen() || !query.prepare(statement))
        return std::nullopt;
    query.addBindValue(character);
    if (before)
        query.addBindValue(*before);
    query.addBindValue(size + 1);
    if (!query.exec())
        return std::nullopt;
    Page result;
    while (query.next()) {
        if (result.entries.size() == size) {
            result.hasOlder = true;
            break;
        }
        result.entries.prepend(entry(query));
    }
    return query.lastError().isValid() ? std::nullopt : std::optional<Page>(std::move(result));
}

std::optional<qint64> ChatHistory::save(QSqlDatabase &database, const QString &character, const QVariantList &pending,
                                      const QJsonArray &context, const QVariantList &request, qint64 removed)
{
    if (!database.isOpen() || !ChatDatabaseBackup::ensureEvidenceColumn(database) || !database.transaction())
        return std::nullopt;
    const auto fail = [&database]() -> std::optional<qint64> { database.rollback(); return std::nullopt; };
    const QString date = QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs);
    if (!run(database, QStringLiteral("INSERT INTO conversations(character_id,context_json,request_context_json,updated_at) "
             "VALUES(?,?,?,?) ON CONFLICT(character_id) DO UPDATE SET context_json=excluded.context_json,"
             "request_context_json=excluded.request_context_json,updated_at=excluded.updated_at"),
             {character, QString::fromUtf8(QJsonDocument(context).toJson(QJsonDocument::Compact)),
              QString::fromUtf8(QJsonDocument(QJsonArray::fromVariantList(request)).toJson(QJsonDocument::Compact)), date}))
        return fail();
    if (removed >= 0 && !run(database, QStringLiteral("DELETE FROM chat_messages WHERE character_id=? AND sequence=?"),
                             {character, removed}))
        return fail();
    qint64 first = 0;
    if (!pending.isEmpty()) {
        QSqlQuery sequence(database);
        if (!sequence.prepare(QStringLiteral("SELECT coalesce(max(sequence)+1,0) FROM chat_messages WHERE character_id=?")))
            return fail();
        sequence.addBindValue(character);
        if (!sequence.exec() || !sequence.next())
            return fail();
        first = sequence.value(0).toLongLong();
        sequence.finish();
        QSqlQuery insert(database);
        if (!insert.prepare(QStringLiteral("INSERT INTO chat_messages(character_id,sequence,kind,text,reasoning,created_at,evidence_json) "
                                         "VALUES(?,?,?,?,?,?,?)")))
            return fail();
        for (qsizetype index = 0; index < pending.size(); ++index) {
            const auto message = pending.at(index).toMap();
            const auto reasoning = message.value(QStringLiteral("reasoning")).toString();
            insert.bindValue(0, character);
            insert.bindValue(1, first + index);
            insert.bindValue(2, message.value(QStringLiteral("kind")).toString());
            insert.bindValue(3, message.value(QStringLiteral("text")).toString());
            insert.bindValue(4, reasoning.isNull() ? QStringLiteral("") : reasoning);
            insert.bindValue(5, message.value(QStringLiteral("time")).toString());
            const auto evidence = QJsonArray::fromVariantList(message.value(QStringLiteral("evidence")).toList());
            insert.bindValue(6, QString::fromUtf8(QJsonDocument(evidence).toJson(QJsonDocument::Compact)));
            if (!insert.exec())
                return fail();
            insert.finish();
        }
    }
    return database.commit() ? std::optional<qint64>(first) : fail();
}

bool ChatHistory::clear(QSqlDatabase &database, const QString &character)
{
    if (!database.transaction())
        return false;
    if (run(database, QStringLiteral("DELETE FROM chat_messages WHERE character_id=?"), {character})
        && run(database, QStringLiteral("DELETE FROM conversations WHERE character_id=?"), {character})
        && database.commit())
        return true;
    database.rollback();
    return false;
}
