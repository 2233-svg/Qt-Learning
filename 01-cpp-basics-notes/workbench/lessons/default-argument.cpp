#include "lesson_trace.hpp"  // 把观察值送到右侧。

int add(int value, int amount = 2)
{
    return value + amount;
}

int main()
{
    lesson::step("两种调用", {{"add(10)", lesson::number(add(10))},
        {"add(10, 4)", lesson::number(add(10, 4))}});
}
