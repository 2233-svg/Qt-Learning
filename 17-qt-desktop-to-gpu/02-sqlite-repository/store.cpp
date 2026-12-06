#include "store.hpp"
#include "course.hpp"
#include <QRegularExpression>
#include <QSqlError>
#include <QSqlQuery>
#include <QUuid>
#include <QVariant>

namespace {
void execute(QSqlQuery& query, const QString& sql)
{
    if (!query.exec(sql)) throw std::runtime_error(query.lastError().text().toStdString());
}
void execute(QSqlQuery& query)
{
    if (!query.exec()) throw std::runtime_error(query.lastError().text().toStdString());
}
struct Transaction {
    QSqlDatabase& database; bool active = true;
    explicit Transaction(QSqlDatabase& db) : database(db)
    { course::require(database.transaction(), "transaction begin failed"); }
    void commit() { course::require(database.commit(), "transaction commit failed"); active = false; }
    ~Transaction() { if (active) database.rollback(); }
};
QString title_checked(QString value)
{
    value = value.trimmed();
    course::require(!value.isEmpty() && value.size() <= 128, "E_TITLE");
    return value;
}
}
TaskStore::TaskStore(const QString& path)
    : connection_name_(QUuid::createUuid().toString()), owner_(QThread::currentThreadId())
{
    try {
        database_ = QSqlDatabase::addDatabase("QSQLITE", connection_name_);
        database_.setDatabaseName(path);
        course::require(database_.open(), "database open failed");
        QSqlQuery query(database_); execute(query, "PRAGMA busy_timeout=1000");
        migrate();
    } catch (...) { cleanup(); throw; }
}
void TaskStore::checkThread() const { course::require(owner_ == QThread::currentThreadId(), "数据库必须在创建连接的线程使用"); }
void TaskStore::cleanup()
{
    database_.close(); database_ = QSqlDatabase(); QSqlDatabase::removeDatabase(connection_name_);
}
TaskStore::~TaskStore() { cleanup(); }
int TaskStore::version() const
{
    checkThread(); QSqlQuery query(database_); execute(query, "PRAGMA user_version");
    course::require(query.next(), "version query failed"); return query.value(0).toInt();
}
void TaskStore::migrate()
{
    int current = version(); course::require(current <= 2, "E_FUTURE_SCHEMA");
    Transaction transaction(database_); QSqlQuery query(database_);
    if (current == 0) {
        execute(query, "CREATE TABLE tasks(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL CHECK(length(title) BETWEEN 1 AND 128), request_key TEXT NOT NULL UNIQUE)");
        execute(query, "PRAGMA user_version=1"); current = 1;
    }
    if (current == 1) {
        execute(query, "ALTER TABLE tasks ADD COLUMN done INTEGER NOT NULL DEFAULT 0 CHECK(done IN (0,1))");
        execute(query, "CREATE INDEX tasks_done_idx ON tasks(done,id)");
        execute(query, "PRAGMA user_version=2");
    }
    transaction.commit();
}
StoredTask TaskStore::create(const QString& input, const QString& key)
{
    checkThread(); const auto title = title_checked(input);
    static const QRegularExpression valid_key("^[A-Za-z0-9_-]{1,64}$");
    course::require(valid_key.match(key).hasMatch(), "E_KEY");
    Transaction transaction(database_); QSqlQuery query(database_);
    query.prepare("SELECT id,title,done FROM tasks WHERE request_key=?"); query.addBindValue(key); execute(query);
    if (query.next()) {
        course::require(query.value(1).toString() == title, "E_KEY_CONFLICT");
        const StoredTask existing{query.value(0).toLongLong(), title, key, query.value(2).toBool()};
        query.finish(); transaction.commit(); return existing;
    }
    query.finish(); query.prepare("INSERT INTO tasks(title,request_key) VALUES(?,?)");
    query.addBindValue(title); query.addBindValue(key); execute(query);
    const auto id = query.lastInsertId().toLongLong(); query.finish(); transaction.commit();
    return {id, title, key, false};
}
QVector<StoredTask> TaskStore::list() const
{
    checkThread(); QSqlQuery query(database_); execute(query, "SELECT id,title,request_key,done FROM tasks ORDER BY id");
    QVector<StoredTask> result;
    while (query.next()) result.push_back({query.value(0).toLongLong(), query.value(1).toString(), query.value(2).toString(), query.value(3).toBool()});
    return result;
}
void TaskStore::insertBatch(const QStringList& titles)
{
    checkThread(); course::require(titles.size() <= 100, "E_BATCH_LIMIT"); Transaction transaction(database_);
    for (const auto& input : titles) {
        const auto title = title_checked(input); QSqlQuery query(database_);
        query.prepare("INSERT INTO tasks(title,request_key) VALUES(?,?)"); query.addBindValue(title);
        query.addBindValue(QUuid::createUuid().toString(QUuid::Id128)); execute(query);
    }
    transaction.commit();
}
