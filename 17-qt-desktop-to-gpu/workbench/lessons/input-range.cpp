// 学习目标：在窄化前检查有限性和上下界，拒绝 NaN。
// 动手实验：将 value 改为 12.5，对照整数性校验。
// 运行前预测：数值有限但不是整数，可以直接当计数吗？
// 验收：默认 NaN 被拒绝；整数 12 合法，12.5 被拒绝。

#include "lesson_trace.hpp"

#include <cmath>
#include <limits>
int main(){
    const double value=std::numeric_limits<double>::quiet_NaN();
    const bool valid=std::isfinite(value)&&value>=0&&value<=1000&&std::floor(value)==value;
    lesson::step("窄化前置条件",{{"合法",lesson::yes(valid)},{"计数",valid?lesson::number(static_cast<int>(value)):"无"}});
}
