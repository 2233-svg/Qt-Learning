// 学习目标：用 JSON 库编码带换行和引号的字段，再解析回原值。
// 动手实验：将 detail 改成带反斜杠的路径，比较单行编码。
// 运行前预测：直接拼接引号会产生什么无效日志？
// 验收：编码为合法单行 JSON，解析后恢复原文本。

#include "lesson_trace.hpp"

#include <QJsonDocument>
#include <QJsonObject>
int main(){
    const QString detail="line 1\n\"quoted\"";
    const QJsonObject event{{"request_id","R-1"},{"event","load_failed"},{"detail",detail}};
    const auto bytes=QJsonDocument(event).toJson(QJsonDocument::Compact);
    const auto restored=QJsonDocument::fromJson(bytes).object().value("detail").toString();
    lesson::step("结构化日志",{{"JSON",bytes.toStdString()},{"文本往返",lesson::yes(restored==detail)}});
}
