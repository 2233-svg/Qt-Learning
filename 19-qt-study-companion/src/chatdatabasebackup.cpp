#include "chatdatabasebackup.h"
#include "chathistory.h"
#include "projectdata.h"

#include <QSqlError>
#include <QSqlQuery>
#include <QSqlRecord>
#include <QTemporaryDir>
#include <QUrl>

bool ChatDatabaseBackup::ensureReasoningColumn(QSqlDatabase &database)
{
    const auto columns = database.record(QStringLiteral("chat_messages"));
    if (columns.contains(QStringLiteral("reasoning")))
        return true;
    QSqlQuery query(database);
    return !columns.isEmpty() && (query.exec(QStringLiteral("ALTER TABLE chat_messages "
        "ADD COLUMN reasoning TEXT NOT NULL DEFAULT ''"))
        || database.record(QStringLiteral("chat_messages")).contains(QStringLiteral("reasoning")));
}

bool ChatDatabaseBackup::ensureEvidenceColumn(QSqlDatabase &database)
{
    const auto columns = database.record(QStringLiteral("chat_messages"));
    if (columns.contains(QStringLiteral("evidence_json")))
        return true;
    QSqlQuery query(database);
    return !columns.isEmpty() && (query.exec(QStringLiteral("ALTER TABLE chat_messages "
        "ADD COLUMN evidence_json TEXT NOT NULL DEFAULT '[]'"))
        || database.record(QStringLiteral("chat_messages")).contains(QStringLiteral("evidence_json")));
}

bool ChatDatabaseBackup::save(const QSqlDatabase &database, const QString &path)
{
    if (!database.isOpen() || path.isEmpty() || QFileInfo(path) == QFileInfo(database.databaseName()))
        return false;
    QTemporaryDir staging;
    if (!staging.isValid())
        return false;
    const QString snapshot = staging.filePath(QStringLiteral("chat.sqlite3"));
    QSqlQuery query(database);
    if (!query.prepare(QStringLiteral("VACUUM INTO ?")))
        return false;
    query.addBindValue(snapshot);
    return query.exec() && ProjectData::copyFileAtomically(snapshot, path);
}

bool ChatDatabaseBackup::restore(QSqlDatabase &database, const QString &source, const QString &previous)
{
    const QFileInfo input(source);
    if (!database.isOpen() || !input.isFile() || input.size() == 0
        || input == QFileInfo(database.databaseName()) || input == QFileInfo(previous))
        return false;

    QSqlQuery query(database);
    if (!query.prepare(QStringLiteral("ATTACH DATABASE ? AS chat_backup")))
        return false;
    auto uri = QUrl::fromLocalFile(input.absoluteFilePath());
    uri.setQuery(QStringLiteral("mode=ro"));
    query.addBindValue(uri.toString(QUrl::FullyEncoded));
    if (!query.exec())
        return false;
    query.finish();

    const auto restoreAttached = [&] {
        if (!query.exec(QStringLiteral("PRAGMA chat_backup.quick_check")) || !query.next()
            || query.value(0).toString() != QStringLiteral("ok") || query.next() || query.lastError().isValid())
            return false;
        query.finish();

        if (!query.exec(QStringLiteral("SELECT name FROM chat_backup.sqlite_master WHERE type='table' "
                                       "AND name IN ('chat_pins','chat_branches')")))
            return false;
        bool hasPins = false;
        bool hasBranches = false;
        while (query.next()) {
            hasPins |= query.value(0).toString() == QStringLiteral("chat_pins");
            hasBranches |= query.value(0).toString() == QStringLiteral("chat_branches");
        }
        if (query.lastError().isValid())
            return false;
        query.finish();

        if (!query.exec(QStringLiteral("PRAGMA chat_backup.table_info(chat_messages)")))
            return false;
        bool hasReasoning = false;
        bool hasEvidence = false;
        while (query.next()) {
            const auto column = query.value(1).toString().toCaseFolded();
            hasReasoning |= column == QStringLiteral("reasoning");
            hasEvidence |= column == QStringLiteral("evidence_json");
        }
        if (query.lastError().isValid())
            return false;
        query.finish();

        if (!query.exec(QStringLiteral("SELECT 1 FROM chat_backup.chat_messages m "
                "WHERE NOT EXISTS(SELECT 1 FROM chat_backup.conversations c WHERE c.character_id=m.character_id) LIMIT 1"))
            || query.next() || query.lastError().isValid())
            return false;
        query.finish();

        if (!save(database, previous) || !ensureEvidenceColumn(database) || !ChatHistory::ensurePinsTable(database)
            || !ChatHistory::ensureBranchesTable(database) || !database.transaction())
            return false;
        const QString reasoning = hasReasoning ? QStringLiteral("COALESCE(reasoning,'')") : QStringLiteral("''");
        const QString evidence = hasEvidence ? QStringLiteral("COALESCE(evidence_json,'[]')") : QStringLiteral("'[]'");
        const bool restored = query.exec(QStringLiteral("DELETE FROM main.chat_pins"))
            && query.exec(QStringLiteral("DELETE FROM main.chat_branches"))
            && query.exec(QStringLiteral("DELETE FROM main.chat_messages"))
            && query.exec(QStringLiteral("DELETE FROM main.conversations"))
            && query.exec(QStringLiteral("INSERT INTO main.conversations "
                "(character_id, context_json, request_context_json, updated_at) "
                "SELECT character_id, context_json, request_context_json, updated_at FROM chat_backup.conversations"))
            && query.exec(QStringLiteral("INSERT INTO main.chat_messages "
                "(character_id, sequence, kind, text, reasoning, created_at, evidence_json) "
                "SELECT character_id, sequence, kind, text, %1, created_at, %2 FROM chat_backup.chat_messages").arg(reasoning, evidence))
            && (!hasPins || query.exec(QStringLiteral("INSERT INTO main.chat_pins(character_id,sequence,created_at) "
                "SELECT p.character_id,p.sequence,p.created_at FROM chat_backup.chat_pins p JOIN main.chat_messages m "
                "ON m.character_id=p.character_id AND m.sequence=p.sequence WHERE m.kind!='note'")))
            && (!hasBranches || query.exec(QStringLiteral("INSERT INTO main.chat_branches(id,owner,parent,anchor,title,created_at) "
                "SELECT id,owner,parent,anchor,title,created_at FROM chat_backup.chat_branches")))
            && database.commit();
        if (!restored)
            database.rollback();
        return restored;
    };
    const bool restored = restoreAttached();
    query.finish();
    query.exec(QStringLiteral("DETACH DATABASE chat_backup"));
    return restored;
}
