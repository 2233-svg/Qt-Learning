// 学习目标：先确定函数的可见行为，再在原工程检查调用约定与反汇编。
// 动手实验：把第二个参数从 4 改成 8，比较调用前后 a。
// 运行前预测：参数按值传入时，函数内部赋值会修改调用方吗？
// 验收：默认返回 7，调用方 a 仍为 3；寄存器和栈位置要在原汇编中验证。

#include "lesson_trace.hpp"

int add(int a,int b){a+=b;lesson::step("被调函数",{{"局部 a",lesson::number(a)}});return a;}
int main(){
    int a=3;const int result=add(a,4);
    lesson::step("回到调用方",{{"a",lesson::number(a)},{"返回值",lesson::number(result)}});
}
