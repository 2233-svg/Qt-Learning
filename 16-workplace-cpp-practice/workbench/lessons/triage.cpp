#include "lesson_trace.hpp"

int main()
{
    const int upperBound = 9;
    for (const int input : {0, 9, 10}) {
        const bool expected = input >= 0 && input <= 10;
        const bool actual = input >= 0 && input <= upperBound;
        lesson::check(actual == expected, actual == expected ? "用例通过" : "复现边界缺陷",
            {{"输入", lesson::number(input)}, {"预期", lesson::yes(expected)},
            {"实际", lesson::yes(actual)}, {"一致", lesson::yes(actual == expected)}});
    }
}
