// 学习目标：区分语法解析成功和业务字段合法。
// 动手实验：将 count 的值从 2 改成字符串 2，观察合法标志。
// 运行前预测：toInt 的默认 0 能代表字段一定存在吗？
// 验收：默认 count 是数字且为正；字符串形式不会通过校验。

#include "lesson_trace.hpp"

#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonParseError>
int main(){
    const QByteArray bytes=R"({"count":2})";QJsonParseError error;
    const auto doc=QJsonDocument::fromJson(bytes,&error);const auto count=doc.object().value("count");
    const bool valid=error.error==QJsonParseError::NoError && doc.isObject() && count.isDouble() && count.toDouble()>0 && count.toDouble()==count.toInt();
    lesson::step("两层校验",{{"语法正确",lesson::yes(error.error==QJsonParseError::NoError)},
        {"字段合法",lesson::yes(valid)}});
}
