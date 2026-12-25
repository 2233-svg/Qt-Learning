// 学习目标：调用 QSaveFile 的 commit 或 cancelWriting，检查正式文件。
// 动手实验：将 commit 改成 true，对照正式内容。
// 运行前预测：写入临时文件就等于替换正式文件了吗？
// 验收：默认取消后仍是 old；提交后变成 new。

#include "lesson_trace.hpp"

#include <QFile>
#include <QSaveFile>
int main(){
    {QFile out("conversation.json");if(!out.open(QIODevice::WriteOnly)||out.write("old")!=3)return 1;}
    QSaveFile save("conversation.json");if(!save.open(QIODevice::WriteOnly)||save.write("new")!=3)return 2;
    const bool commit=false;
    if(commit){if(!save.commit())return 3;}else save.cancelWriting();
    QFile in("conversation.json");if(!in.open(QIODevice::ReadOnly))return 4;
    lesson::step("读正式文件",{{"内容",in.readAll().toStdString()}});
}
