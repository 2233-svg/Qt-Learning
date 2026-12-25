// 学习目标：对原仓储提交重复主键，检查整批回滚。
// 动手实验：把第二条路径从 a 改为 b，比较批次是否提交。
// 运行前预测：DELETE 已经执行，后面的 INSERT 失败会丢掉旧索引吗？
// 验收：默认重复路径抛错，读回仍是原来的 old。

#include "lesson_trace.hpp"

#include "sqlite_store.h"
#include <QCoreApplication>
#include <QTemporaryDir>
#include <stdexcept>
int main(int argc,char** argv){
    QCoreApplication app(argc,argv);QTemporaryDir dir;if(!dir.isValid())return 1;
    vault::SqliteStore store(dir.filePath("index.db"));store.replaceAll({{"old","old","old","saved"}});
    try{store.replaceAll({{"1","A","a","one"},{"2","B","a","two"}});}
    catch(const std::runtime_error& error){lesson::step("批次失败",{{"原因",error.what()}});}
    for(const auto& document:store.loadAll())lesson::step("正式索引",{{"路径",document.path.toStdString()}});
}
