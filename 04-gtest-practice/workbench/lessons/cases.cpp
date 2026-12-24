#include "lesson_trace.hpp"

int main()
{
    struct Case { int input; bool expected; };
    bool passed = true;
    for (const auto test : {Case{2, true}, Case{0, false}, Case{-1, false}}) {
        const bool actual = test.input > 0;
        passed = passed && actual == test.expected;
        lesson::step("一组参数", {{"输入", lesson::number(test.input)}, {"期望", lesson::yes(test.expected)},
            {"实际", lesson::yes(actual)}});
    }
    return passed ? 0 : 1;
}
