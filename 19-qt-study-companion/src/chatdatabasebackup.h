#pragma once

#include <QSqlDatabase>

namespace ChatDatabaseBackup
{
bool ensureEvidenceColumn(QSqlDatabase &database);
bool ensureReasoningColumn(QSqlDatabase &database);
bool save(const QSqlDatabase &database, const QString &path);
bool restore(QSqlDatabase &database, const QString &source, const QString &previous);
}
