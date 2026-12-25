#include <gtest/gtest.h>
#include "lesson_trace.hpp" // 工作台用它显示数据。GoogleTest 由 EXPECT_EQ 来判定结果。

namespace {
// 被测函数。测试的任务是检查它有没有按约定返回结果。
int add(int left, int right)
{
    return left + right;
}

// TEST(测试套件名, 用例名)。一个用例验证一个明确的行为。
TEST(AdditionTest, AddsPositiveNumbers)
{
    // 先写下正确答案，再调用被测函数得到实际结果。
    const int expected = 7;
    const int actual = add(3, 4);
    // 这一步只把输入、期望和实际值显示在右侧。
    lesson::step("EXPECT_EQ 检查计算结果", {
        {"输入", "3 + 4"},
        {"期望", lesson::number(expected)},
        {"实际", lesson::number(actual)},
    });

    EXPECT_EQ(expected, actual); // 不相等时，GoogleTest 会记录失败位置和值。
}

// 同一个函数可以有多个独立用例，这条专门验证两个负数相加。
TEST(AdditionTest, AddsNegativeNumbers)
{
    const int expected = -5;
    const int actual = add(-2, -3);
    lesson::step("同一被测函数也检查负数", {
        {"输入", "-2 + -3"},
        {"期望", lesson::number(expected)},
        {"实际", lesson::number(actual)},
    });

    EXPECT_EQ(expected, actual);
}
} // namespace
