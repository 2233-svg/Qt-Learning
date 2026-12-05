#pragma once
#include "ranker.h"
#include <QSqlDatabase>
#include <QString>
#include <QVector>
namespace vault {
class SqliteStore {
public:
    explicit SqliteStore(const QString& databasePath);
    ~SqliteStore();
    SqliteStore(const SqliteStore&) = delete;
    SqliteStore& operator=(const SqliteStore&) = delete;
    void replaceAll(const QVector<Document>& documents);
    QVector<Document> loadAll();
private:
    QString m_connectionName;
    QSqlDatabase m_database;
};
}
