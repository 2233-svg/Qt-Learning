// 学习目标：解释为什么一个函数改不到调用方、另一个可以。
// 动手实验：把两个函数的加数从 2 改为 3，预测每一帧。
// 运行前预测：按值调用修改的是哪一个 int？
// 验收：默认两帧是 7 和 9。

#include "lesson_trace.hpp"

void addByValue(int points) { points += 2; }
void addByReference(int& points) { points += 2; }

int main()
{
    int score = 7;
    addByValue(score);
    lesson::step("按值传参后", {{"调用方的 score", lesson::number(score)}});
    addByReference(score);
    lesson::step("按引用传参后", {{"调用方的 score", lesson::number(score)}});
}
