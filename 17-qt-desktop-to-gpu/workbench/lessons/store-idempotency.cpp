// 学习目标：实际调用原 SQLite 仓储，比较相同键的 ID。
// 动手实验：将 secondKey 改成 K-2，检查行数和两个 ID。
// 运行前预测：网络重试相同创建请求时，如何避免重复写入？
// 验收：默认两次返回同一 ID，只有 1 行。

#include "lesson_trace.hpp"

#include "store.hpp"
#include <QCoreApplication>
#include <QTemporaryDir>
int main(int argc,char** argv){
    QCoreApplication app(argc,argv);QTemporaryDir dir;if(!dir.isValid())return 1;
    TaskStore store(dir.filePath("tasks.db"));const QString secondKey="K-1";
    const auto first=store.create("learn","K-1"),second=store.create("learn",secondKey);
    lesson::step("请求键去重",{{"相同 ID",lesson::yes(first.id==second.id)},{"行数",lesson::number(store.list().size())}});
}
