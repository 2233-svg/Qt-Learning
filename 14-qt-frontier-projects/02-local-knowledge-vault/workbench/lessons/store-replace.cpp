// 学习目标：实际写入 SQLite 并读回 replaceAll 的结果。
// 动手实验：在第二批里加入第三条文档，重新读回。
// 运行前预测：replaceAll 是追加还是替换？
// 验收：第一批两条，第二批后只剩 b 一条。

#include "lesson_trace.hpp"

#include "sqlite_store.h"
#include <QCoreApplication>
#include <QTemporaryDir>
int main(int argc,char** argv){
    QCoreApplication app(argc,argv);QTemporaryDir dir;if(!dir.isValid())return 1;
    vault::SqliteStore store(dir.filePath("index.db"));
    store.replaceAll({{"1","A","a","one"},{"2","B","b","two"}});
    lesson::step("第一批",{{"数量",lesson::number(store.loadAll().size())}});
    store.replaceAll({{"2","B updated","b","new"}});
    const auto loaded=store.loadAll();
    lesson::step("替换后",{{"数量",lesson::number(loaded.size())},{"标题",loaded.first().title.toStdString()}});
}
