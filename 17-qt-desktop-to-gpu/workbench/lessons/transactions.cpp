#include "lesson_trace.hpp"
#include <QCoreApplication>
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QVariant>

int main()
{
    int argc = 1;
    char name[] = "exercise";
    char* argv[] = {name, nullptr};
    QCoreApplication app(argc, argv);
    auto db = QSqlDatabase::addDatabase("QSQLITE");
    db.setDatabaseName(":memory:");
    if (!db.open()) return 1;
    QSqlQuery query(db);
    if (!query.exec("CREATE TABLE events (id INTEGER)") || !db.transaction()
        || !query.exec("INSERT INTO events VALUES (1)")) return 2;
    const auto count = [&] {
        if (!query.exec("SELECT count(*) FROM events") || !query.next()) return -1;
        return query.value(0).toInt();
    };
    lesson::step("事务内", {{"行数", lesson::number(count())}});
    query.finish();
    const bool commit = false;
    if (commit ? !db.commit() : !db.rollback())
        return 3;
    lesson::step(commit ? "提交后" : "回滚后", {{"行数", lesson::number(count())}});
}
