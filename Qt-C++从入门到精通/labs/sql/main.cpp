#include <QApplication>
#include <QMessageBox>
#include <QSqlDatabase>
#include <QSqlError>
#include <QSqlQuery>
#include <QVariant>

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);
    QSqlDatabase db = QSqlDatabase::addDatabase(QStringLiteral("QSQLITE"));
    db.setDatabaseName(QStringLiteral(":memory:"));
    if (!db.open()) {
        QMessageBox::critical(nullptr, QStringLiteral("SQLite 驱动不可用"), db.lastError().text());
        return 1;
    }

    QSqlQuery query(db);
    if (!query.exec(QStringLiteral("CREATE TABLE lessons (id INTEGER PRIMARY KEY, title TEXT)"))
        || !query.prepare(QStringLiteral("INSERT INTO lessons(title) VALUES (?)"))) {
        QMessageBox::critical(nullptr, QStringLiteral("SQL 错误"), query.lastError().text());
        return 1;
    }
    query.addBindValue(QStringLiteral("Qt SQL 入门"));
    if (!query.exec()) {
        QMessageBox::critical(nullptr, QStringLiteral("SQL 错误"), query.lastError().text());
        return 1;
    }

    QStringList rows;
    if (!query.exec(QStringLiteral("SELECT id, title FROM lessons ORDER BY id"))) {
        QMessageBox::critical(nullptr, QStringLiteral("SQL 错误"), query.lastError().text());
        return 1;
    }
    while (query.next())
        rows << QStringLiteral("%1：%2").arg(query.value(0).toInt()).arg(query.value(1).toString());
    QMessageBox::information(nullptr, QStringLiteral("查询结果"), rows.join(QLatin1Char('\n')));
    return 0;
}
