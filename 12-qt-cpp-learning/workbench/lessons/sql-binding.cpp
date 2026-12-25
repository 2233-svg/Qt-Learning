// 学习目标：将文本当参数绑定，观察 commit 和 rollback 的真实结果。
// 动手实验：将 commit 改成 true，再查询最终行数。
// 运行前预测：标题中的单引号会破坏 SQL 语句吗？
// 验收：默认回滚后 0 行；提交后 1 行。

#include "lesson_trace.hpp"

#include <QCoreApplication>
#include <QSqlDatabase>
#include <QSqlQuery>
int main(int argc,char** argv){
    QCoreApplication app(argc,argv);
    auto db=QSqlDatabase::addDatabase("QSQLITE");db.setDatabaseName(":memory:");if(!db.open())return 1;
    QSqlQuery query(db);if(!query.exec("CREATE TABLE notes(title TEXT)"))return 2;
    if(!db.transaction())return 3;
    if(!query.prepare("INSERT INTO notes VALUES(?)"))return 4;
    const QString title="Alice's Qt";query.addBindValue(title);if(!query.exec())return 5;
    const bool commit=false;
    if(!(commit?db.commit():db.rollback()))return 6;
    if(!query.exec("SELECT count(*) FROM notes")||!query.next())return 7;
    lesson::step("事务结束后查询",{{"提交",lesson::yes(commit)},{"行数",lesson::number(query.value(0).toInt())}});
}
