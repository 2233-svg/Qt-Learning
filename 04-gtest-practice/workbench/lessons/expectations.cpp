#include "lesson_trace.hpp"

#include <gtest/gtest.h>

namespace {
int add(int left, int right)
{
    return left + right;
}

TEST(AdditionTest, AddsPositiveNumbers)
{
    const int expected = 7;
    const int actual = add(3, 4);
    lesson::step("EXPECT_EQ 检查计算结果", {
        {"输入", "3 + 4"},
        {"期望", lesson::number(expected)},
        {"实际", lesson::number(actual)},
    });

    EXPECT_EQ(expected, actual);
}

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
