// 学习目标：将通过和失败映射为脚本能判断的退出状态。
// 动手实验：将 actual 改成 9，观察失败帧与进程退出码。
// 运行前预测：程序打印失败但返回 0，自动构建会如何判断？
// 验收：默认返回 0；改错后返回 1。构建与交付在原说明继续操作。

#include "lesson_trace.hpp"

int main(){
    const int actual=10,expected=10;const bool passed=actual==expected;
    lesson::check(passed,"自动检查",{{"实际",lesson::number(actual)},{"期望",lesson::number(expected)}});
    return passed?0:1;
}
