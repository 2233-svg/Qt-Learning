#include "lesson_trace.hpp"  // 把观察值送到右侧。

int square(int value)
{
    return value * value;
}

int main()
{
    const int input = 4;
    const int result = square(input);
    lesson::step("调用方收到返回值", {{"input", lesson::number(input)}, {"result", lesson::number(result)}});
}
