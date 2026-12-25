// 学习目标：先读取 version 与 messages 类型，合法后再生成状态。
// 动手实验：将 version 从 1 改成 2，或将 messages 改为字符串。
// 运行前预测：JSON 能解析是否意味着当前程序能理解这个版本？
// 验收：默认版本 1 和数组通过；未知版本或错误字段类型被拒绝。

#include "lesson_trace.hpp"

#include <QJsonDocument>
#include <QJsonObject>
int main(){
    const auto doc=QJsonDocument::fromJson(R"({"version":1,"messages":[]})");
    const auto object=doc.object();const auto version=object.value("version");
    const bool valid=doc.isObject() && version.isDouble() && version.toDouble()==1 && object.value("messages").isArray();
    lesson::step("文件模式校验",{{"可加载",lesson::yes(valid)}});
}
