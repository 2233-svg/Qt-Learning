// 学习目标：用原 FrameDecoder 提取连续帧而不合并载荷。
// 动手实验：截掉最后一字节，观察本次只完成几帧。
// 运行前预测：一次 feed 可以产出多条消息吗？
// 验收：默认得到 12.5 和 18.0 两条帧；截断时只完成第一帧。

#include "lesson_trace.hpp"

#include "telemetry.h"
int main(){
    orbit::FrameDecoder decoder;QVector<QByteArray> completed;QString error;
    QByteArray input=orbit::encodeFrame("12.5")+orbit::encodeFrame("18.0");
    if(!decoder.feed(input,&completed,&error))return 1;
    for(const auto& value:completed)lesson::step("完整帧",{{"载荷",value.toStdString()}});
    lesson::step("本次交付",{{"帧数",lesson::number(completed.size())}});
}
