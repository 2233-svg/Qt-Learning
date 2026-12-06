#include "store.hpp"
#include "course.hpp"
#include <QCoreApplication>
#include <QSqlQuery>
#include <QTemporaryDir>

int main(int argc, char** argv)
{
    QCoreApplication app(argc, argv);
    return course::run("[02] Qt SQL：仓储、事务、迁移与幂等键", [] {
        QTemporaryDir directory(QCoreApplication::applicationDirPath() + "/sql-practice-XXXXXX");
        course::require(directory.isValid(), "temporary directory failed");
        const auto path = directory.filePath("tasks.sqlite");
        {
            auto legacy = QSqlDatabase::addDatabase("QSQLITE", "legacy"); legacy.setDatabaseName(path);
            course::require(legacy.open(), "legacy database open failed");
            { QSqlQuery query(legacy);
              course::require(query.exec("CREATE TABLE tasks(id INTEGER PRIMARY KEY AUTOINCREMENT,title TEXT NOT NULL,request_key TEXT NOT NULL UNIQUE)"), "legacy schema failed");
              course::require(query.exec("INSERT INTO tasks VALUES(1,'old task','legacy-1')"), "legacy seed failed");
              course::require(query.exec("PRAGMA user_version=1"), "legacy version failed"); }
            legacy.close();
        }
        QSqlDatabase::removeDatabase("legacy");
        {
            TaskStore store(path);
            course::expect(store.version(), 2, "从 v1 升级到 v2");
            course::require(store.list().size() == 1 && !store.list()[0].done, "旧数据或默认值丢失");
            const auto created = store.create(QStringLiteral("中文任务 ' 不拼接SQL"), "request-1");
            const auto again = store.create(created.title, "request-1");
            course::expect(again.id, created.id, "相同键重复请求返回相同记录");
            bool conflict = false;
            try { store.create("different", "request-1"); } catch (const std::exception&) { conflict = true; }
            course::require(conflict, "相同键不同标题应拒绝");
            const auto before = store.list().size();
            bool rolled_back = false;
            try { store.insertBatch({"valid first row", " "}); } catch (const std::exception&) { rolled_back = true; }
            course::require(rolled_back, "非法标题应使整个批次失败");
            course::expect(store.list().size(), before, "批次失败后没有半份数据");
        }
        TaskStore reopened(path);
        course::expect(reopened.list().size(), qsizetype{2}, "重新打开后仍有两条数据");
        std::cout << "临时数据库已完成持久化重开验证，连接销毁后目录自动清理。\n";
    });
}
