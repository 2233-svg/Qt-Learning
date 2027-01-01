#include "chathistory.h"
#include "chatdatabasebackup.h"

#include <QDateTime>
#include <QJsonDocument>
#include <QRegularExpression>
#include <QSet>
#include <QSqlError>
#include <QSqlQuery>
#include <QSqlRecord>
#include <QThread>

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

bool ChatHistory::ensurePinsTable(QSqlDatabase &database)
{
    return database.isOpen() && run(database, QStringLiteral("CREATE TABLE IF NOT EXISTS chat_pins("
        "character_id TEXT NOT NULL,sequence INTEGER NOT NULL,created_at TEXT NOT NULL,"
        "PRIMARY KEY(character_id,sequence)) WITHOUT ROWID"), {});
}

QVariantList ChatHistory::pins(const QSqlDatabase &database, const QString &character)
{
    QSqlQuery query(database);
    if (!database.isOpen() || !query.prepare(QStringLiteral("SELECT m.sequence,m.kind,substr(m.text,1,4000),m.created_at,"
        "(m.kind IN ('user','assistant') AND coalesce(m.evidence_json,'[]')='[]') "
        "FROM chat_messages m JOIN chat_pins p ON p.character_id=m.character_id AND p.sequence=m.sequence "
        "WHERE p.character_id=? ORDER BY p.created_at DESC,p.sequence DESC LIMIT ?")))
        return {};
    query.addBindValue(character);
    query.addBindValue(MaxPins);
    QVariantList result;
    if (query.exec()) {
        while (query.next()) {
            result.append(QVariantMap{{QStringLiteral("sequence"), QString::number(query.value(0).toLongLong())},
                {QStringLiteral("kind"), query.value(1)}, {QStringLiteral("text"), query.value(2)},
                {QStringLiteral("time"), query.value(3)}, {QStringLiteral("context"), query.value(4).toBool()}});
        }
    }
    return query.lastError().isValid() ? QVariantList{} : result;
}

bool ChatHistory::setPinned(QSqlDatabase &database, const QString &character, qint64 sequence, bool pinned)
{
    if (character.isEmpty() || sequence < 0 || !ensurePinsTable(database))
        return false;
    if (!pinned)
        return run(database, QStringLiteral("DELETE FROM chat_pins WHERE character_id=? AND sequence=?"), {character, sequence});
    QSqlQuery query(database);
    if (!query.prepare(QStringLiteral("INSERT INTO chat_pins(character_id,sequence,created_at) "
        "SELECT character_id,sequence,? FROM chat_messages WHERE character_id=? AND sequence=? AND kind != 'note' "
        "AND ((SELECT count(*) FROM chat_pins WHERE character_id=?) < ? "
        "OR EXISTS(SELECT 1 FROM chat_pins WHERE character_id=? AND sequence=?)) "
        "ON CONFLICT(character_id,sequence) DO UPDATE SET created_at=chat_pins.created_at")))
        return false;
    for (const auto &parameter : QVariantList{QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs),
             character, sequence, character, MaxPins, character, sequence})
        query.addBindValue(parameter);
    return query.exec() && query.numRowsAffected() == 1;
}

std::optional<QVariantList> ChatHistory::search(const QSqlDatabase &database, const QString &character, const QString &text, int offset)
{
    if (!database.isOpen())
        return std::nullopt;
    const QRegularExpression separators(QStringLiteral("[\\s，、,]+"));
    auto terms = text.left(240).split(separators, Qt::SkipEmptyParts);
    terms.removeDuplicates();
    if (terms.isEmpty())
        return QVariantList{};
    terms = terms.mid(0, 8);
    QString sql = QStringLiteral("SELECT character_id,sequence,kind,created_at,instr(lower(text),lower(?)),"
        "substr(text,max(1,instr(lower(text),lower(?))-42),190) FROM chat_messages WHERE kind!='note'");
    if (!character.isEmpty())
        sql += QStringLiteral(" AND character_id=?");
    sql += QStringLiteral(" AND instr(lower(text),lower(?))>0").repeated(terms.size());
    sql += QStringLiteral(" ORDER BY created_at DESC,character_id,sequence DESC LIMIT 21 OFFSET ?");
    QSqlQuery query(database);
    query.setForwardOnly(true);
    if (!query.prepare(sql))
        return std::nullopt;
    query.addBindValue(terms.first());
    query.addBindValue(terms.first());
    if (!character.isEmpty())
        query.addBindValue(character);
    for (const auto &term : std::as_const(terms))
        query.addBindValue(term);
    query.addBindValue(qMax(0, offset));
    if (!query.exec())
        return std::nullopt;
    QVariantList result;
    while (query.next()) {
        if (QThread::currentThread()->isInterruptionRequested())
            return std::nullopt;
        QString excerpt = query.value(5).toString().simplified();
        if (query.value(4).toInt() > 43)
            excerpt.prepend(u'…');
        if (query.value(5).toString().size() == 190)
            excerpt.append(u'…');
        result.append(QVariantMap{{QStringLiteral("character"), query.value(0)},
            {QStringLiteral("sequence"), QString::number(query.value(1).toLongLong())},
            {QStringLiteral("kind"), query.value(2)}, {QStringLiteral("time"), query.value(3)},
            {QStringLiteral("excerpt"), excerpt}});
    }
    return query.lastError().isValid() ? std::nullopt : std::optional<QVariantList>(std::move(result));
}

std::optional<QVariantList> ChatHistory::around(const QSqlDatabase &database, const QString &character, qint64 sequence, int radius)
{
    if (!database.isOpen() || sequence < 0)
        return std::nullopt;
    const auto columns = database.record(QStringLiteral("chat_messages"));
    const QString statement = QStringLiteral("SELECT sequence,kind,text,%1,created_at,%2 FROM chat_messages WHERE character_id=?")
        .arg(columns.contains(QStringLiteral("reasoning")) ? QStringLiteral("reasoning") : QStringLiteral("''"),
             columns.contains(QStringLiteral("evidence_json")) ? QStringLiteral("evidence_json") : QStringLiteral("'[]'"));
    const auto side = [&](bool older, int limit) -> std::optional<QVariantList> {
        QSqlQuery query(database);
        if (!query.prepare(statement + (older ? QStringLiteral(" AND sequence<=? ORDER BY sequence DESC LIMIT ?")
            : QStringLiteral(" AND sequence>? ORDER BY sequence ASC LIMIT ?"))))
            return std::nullopt;
        query.addBindValue(character);
        query.addBindValue(sequence);
        query.addBindValue(limit);
        if (!query.exec())
            return std::nullopt;
        QVariantList result;
        while (query.next()) {
            if (older)
                result.prepend(entry(query));
            else
                result.append(entry(query));
        }
        return query.lastError().isValid() ? std::nullopt : std::optional<QVariantList>(std::move(result));
    };
    radius = qBound(1, radius, 50);
    const auto before = side(true, radius + 1);
    if (!before || before->isEmpty() || before->last().toMap().value(QStringLiteral("sequence")).toLongLong() != sequence)
        return std::nullopt;
    const auto after = side(false, radius);
    return after ? std::optional<QVariantList>(*before + *after) : std::nullopt;
}

QList<ChatHistory::ReviewTurn> ChatHistory::reviewTurns(const QSqlDatabase &database, const QString &character,
                                                       const QDateTime &before)
{
    QSqlQuery query(database);
    if (!database.isOpen() || !query.prepare(QStringLiteral(
        "SELECT kind,substr(text,1,4000),created_at FROM chat_messages WHERE character_id=? "
        "AND kind IN ('user','assistant','local-user','local-assistant') ORDER BY sequence DESC LIMIT 500")))
        return {};
    query.addBindValue(character);
    if (!query.exec())
        return {};
    QList<ReviewTurn> turns;
    QSet<QString> seen;
    QString reply, replyKind;
    while (query.next()) {
        const auto kind = query.value(0).toString();
        const auto text = query.value(1).toString().trimmed();
        if (kind.endsWith(QStringLiteral("assistant"))) {
            reply = text;
            replyKind = kind;
            continue;
        }
        auto key = text.simplified().toCaseFolded();
        while (key.endsWith(u'?') || key.endsWith(u'？'))
            key.chop(1);
        key = key.trimmed();
        const auto asked = QDateTime::fromString(query.value(2).toString(), Qt::ISODate);
        if (!seen.contains(key) && asked.isValid() && asked <= before && !reply.isEmpty()
            && ((kind == QStringLiteral("user") && replyKind == QStringLiteral("assistant"))
                || (kind == QStringLiteral("local-user") && replyKind == QStringLiteral("local-assistant"))))
            turns.append({text, reply, asked});
        seen.insert(key);
        reply.clear();
        replyKind.clear();
    }
    return query.lastError().isValid() ? QList<ReviewTurn>{} : turns;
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
    if (!database.isOpen() || !ChatDatabaseBackup::ensureEvidenceColumn(database)
        || (removed >= 0 && !ensurePinsTable(database)) || !database.transaction())
        return std::nullopt;
    const auto fail = [&database]() -> std::optional<qint64> { database.rollback(); return std::nullopt; };
    const QString date = QDateTime::currentDateTimeUtc().toString(Qt::ISODateWithMs);
    if (!run(database, QStringLiteral("INSERT INTO conversations(character_id,context_json,request_context_json,updated_at) "
             "VALUES(?,?,?,?) ON CONFLICT(character_id) DO UPDATE SET context_json=excluded.context_json,"
             "request_context_json=excluded.request_context_json,updated_at=excluded.updated_at"),
             {character, QString::fromUtf8(QJsonDocument(context).toJson(QJsonDocument::Compact)),
              QString::fromUtf8(QJsonDocument(QJsonArray::fromVariantList(request)).toJson(QJsonDocument::Compact)), date}))
        return fail();
    if (removed >= 0 && (!run(database, QStringLiteral("DELETE FROM chat_pins WHERE character_id=? AND sequence=?"), {character, removed})
        || !run(database, QStringLiteral("DELETE FROM chat_messages WHERE character_id=? AND sequence=?"), {character, removed})))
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
    if (!ensurePinsTable(database) || !database.transaction())
        return false;
    if (run(database, QStringLiteral("DELETE FROM chat_pins WHERE character_id=?"), {character})
        && run(database, QStringLiteral("DELETE FROM chat_messages WHERE character_id=?"), {character})
        && run(database, QStringLiteral("DELETE FROM conversations WHERE character_id=?"), {character})
        && database.commit())
        return true;
    database.rollback();
    return false;
}
