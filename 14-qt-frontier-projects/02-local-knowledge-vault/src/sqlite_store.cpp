#include "sqlite_store.h"
#include <QDir>
#include <QFileInfo>
#include <QSqlError>
#include <QSqlQuery>
#include <QUuid>
#include <stdexcept>
namespace vault {
SqliteStore::SqliteStore(const QString& databasePath)
    : m_connectionName(QStringLiteral("vault-%1").arg(
          QUuid::createUuid().toString(QUuid::WithoutBraces)))
{
    const QFileInfo info(databasePath);
    if (!QDir().mkpath(info.absolutePath()))
        throw std::runtime_error("Cannot create the local data directory");
    m_database = QSqlDatabase::addDatabase(QStringLiteral("QSQLITE"), m_connectionName);
    m_database.setDatabaseName(databasePath);
    if (!m_database.open()) throw std::runtime_error(m_database.lastError().text().toStdString());
    QSqlQuery query(m_database);
    if (!query.exec(QStringLiteral(
            "CREATE TABLE IF NOT EXISTS documents ("
            "path TEXT PRIMARY KEY, title TEXT NOT NULL, body TEXT NOT NULL)")))
        throw std::runtime_error(query.lastError().text().toStdString());
}
SqliteStore::~SqliteStore()
{
    const QString name = m_connectionName;
    m_database.close();
    m_database = QSqlDatabase();
    QSqlDatabase::removeDatabase(name);
}
void SqliteStore::replaceAll(const QVector<Document>& documents)
{
    if (!m_database.transaction()) throw std::runtime_error(m_database.lastError().text().toStdString());
    QSqlQuery clear(m_database);
    if (!clear.exec(QStringLiteral("DELETE FROM documents"))) {
        m_database.rollback(); throw std::runtime_error(clear.lastError().text().toStdString());
    }
    QSqlQuery insert(m_database);
    insert.prepare(QStringLiteral(
        "INSERT INTO documents(path, title, body) VALUES(:path, :title, :body)"));
    for (const Document& document : documents) {
        insert.bindValue(QStringLiteral(":path"), document.path);
        insert.bindValue(QStringLiteral(":title"), document.title);
        insert.bindValue(QStringLiteral(":body"), document.body);
        if (!insert.exec()) {
            m_database.rollback(); throw std::runtime_error(insert.lastError().text().toStdString());
        }
    }
    if (!m_database.commit()) throw std::runtime_error(m_database.lastError().text().toStdString());
}
QVector<Document> SqliteStore::loadAll()
{
    QVector<Document> documents;
    QSqlQuery query(m_database);
    if (!query.exec(QStringLiteral(
            "SELECT path, title, body FROM documents ORDER BY path COLLATE NOCASE")))
        throw std::runtime_error(query.lastError().text().toStdString());
    while (query.next()) {
        Document document;
        document.path = query.value(0).toString();
        document.id = document.path;
        document.title = query.value(1).toString();
        document.body = query.value(2).toString();
        documents.append(std::move(document));
    }
    return documents;
}
}
