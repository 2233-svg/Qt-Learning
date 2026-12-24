#include "lesson_trace.hpp"

int main()
{
    const int expected = 7;
    const int actual = 3 + 4;
    lesson::step("检查加法结果", {{"期望", lesson::number(expected)}, {"实际", lesson::number(actual)},
        {"相等", lesson::yes(actual == expected)}});
    return actual == expected ? 0 : 1;
}
