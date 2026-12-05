#include "sqlite_store.h"
#include <QCoreApplication>
#include <QTemporaryDir>
#include <cstdlib>
#include <iostream>
namespace {
void check(bool condition, const char* message) {
    if (!condition) { std::cerr << "FAIL: " << message << '\n'; std::exit(1); }
}
}
int main(int argc, char* argv[])
{
    QCoreApplication app(argc, argv);
    QTemporaryDir directory;
    check(directory.isValid(), "temporary database directory is available");
    const QString databasePath = directory.path() + QStringLiteral("/vault.db");
    vault::Document expected;
    expected.id = QStringLiteral("id-1");
    expected.path = directory.path() + QStringLiteral("/quoted_'路径.md");
    expected.title = QStringLiteral("A title's test");
    expected.body = QStringLiteral("Text with 'quotes' and 中文");
    {
        vault::SqliteStore store(databasePath);
        store.replaceAll({expected});
        const auto documents = store.loadAll();
        check(documents.size() == 1, "insert and load one document");
        check(documents.first().path == expected.path, "quoted path round-trips");
        check(documents.first().title == expected.title, "quoted title round-trips");
        check(documents.first().body == expected.body, "UTF-8 body round-trips");
    }
    {
        vault::SqliteStore reopened(databasePath);
        check(reopened.loadAll().size() == 1, "document persists after reopening");
        reopened.replaceAll({});
        check(reopened.loadAll().isEmpty(), "transactional replacement can clear data");
    }
    std::cout << "All vault storage checks passed\n";
}
