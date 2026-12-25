// 学习目标：调用原 parseReading，失败时不使用输出值。
// 动手实验：把 12x 改为 12.0，再比较解析状态。
// 运行前预测：nan 是文本形式的数，能作为有效趋势读数吗？
// 验收：12.5 成功；12x 和 nan 被拒绝。

#include "lesson_trace.hpp"

#include "telemetry.h"
int main(){
    for(const QByteArray input:{QByteArray("12.5"),QByteArray("12x"),QByteArray("nan")}){
        double value=0;const bool ok=orbit::parseReading(input,&value);
        lesson::step("读数校验",{{"文本",input.toStdString()},{"接受",lesson::yes(ok)},
            {"有效值",ok?std::to_string(value):"无"}});
    }
}
