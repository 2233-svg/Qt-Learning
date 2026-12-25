// 学习目标：用一个依赖关系比较寄存器旧值和前递的新值。
// 动手实验：将 forwarding 改成 false，对照结果为何错误；再在原课加入停顿。
// 运行前预测：禁用前递时，正确处理应直接读旧值还是等待？
// 验收：默认使用前递值 7 得到 8；直接读旧值会错误得到 1。

#include "lesson_trace.hpp"

int main(){
    const int registerValue=0,executedResult=7;const bool forwarding=true;
    const int operand=forwarding?executedResult:registerValue;
    const int actual=operand+1;
    lesson::step("数据依赖",{{"操作数",lesson::number(operand)},{"结果",lesson::number(actual)},
        {"满足顺序语义",lesson::yes(actual==8)}});
}
