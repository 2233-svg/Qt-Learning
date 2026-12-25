#include "lesson_trace.hpp"  // 把观察值送到右侧。

struct Counter {
    Counter() : Counter(0) {}
    explicit Counter(int start) : value(start) {}
    int value;
};

int main()
{
    Counter first;
    Counter second(4);
    lesson::step("两种构造", {{"first", lesson::number(first.value)}, {"second", lesson::number(second.value)}});
}
