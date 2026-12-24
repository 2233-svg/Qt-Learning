#include "lesson_trace.hpp"

int main()
{
    const int upperBound = 9;
    for (const int input : {0, 9, 10}) {
        const bool expected = input >= 0 && input <= 10;
        const bool actual = input >= 0 && input <= upperBound;
        lesson::step("回放输入", {{"输入", lesson::number(input)}, {"预期", lesson::yes(expected)},
            {"实际", lesson::yes(actual)}, {"一致", lesson::yes(actual == expected)}});
    }
}
