// 学习目标：使用构造函数和委托构造保证初始值。
// 动手实验：把 second 的初值改成 9，观察 first.add() 后两者。
// 运行前预测：修改一个对象会影响另一个对象吗？
// 验收：默认 first 从 0 变为 1，second 保持 4。

#include "lesson_trace.hpp"

class Counter {
public:
    Counter() : Counter(0) {}
    explicit Counter(int start) : value_(start) {}
    void add() { ++value_; }
    int value() const { return value_; }
private:
    int value_;
};

int main()
{
    Counter first;
    Counter second(4);
    lesson::step("构造两个对象", {{"first", lesson::number(first.value())},
        {"second", lesson::number(second.value())}});
    first.add();
    lesson::step("只更新第一个对象", {{"first", lesson::number(first.value())},
        {"second", lesson::number(second.value())}});
}
