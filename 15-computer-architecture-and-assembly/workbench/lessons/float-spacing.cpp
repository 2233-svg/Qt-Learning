// 学习目标：使用 nextafter 观察不同数量级的 float 精度。
// 动手实验：把 value 改成 1.0f，再看下一浮点数的差。
// 运行前预测：在足够大的 float 上加 1 一定变大吗？
// 验收：16777216 的下一 float 相差 2，加 1 后仍等于原数。

#include "lesson_trace.hpp"

#include <cmath>
#include <limits>
int main(){
    const float value=16777216.0f;
    const float next=std::nextafter(value,std::numeric_limits<float>::infinity());
    lesson::step("本机浮点间距",{{"间距",std::to_string(next-value)},
        {"加一后不同",lesson::yes(value+1.0f!=value)}});
}
