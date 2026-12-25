#include <gtest/gtest.h>
#include "lesson_trace.hpp"

namespace {
int add(int left, int right)
{
    return left + right;
}

TEST(AdditionTest, AddsPositiveNumbers)
{
    const int expected = 7;
    const int actual = add(3, 4);
    lesson::step("观察正数相加", {
        {"输入", "3 + 4"}, {"期望", lesson::number(expected)}, {"实际", lesson::number(actual)},
    });
    EXPECT_EQ(expected, actual);
}

TEST(AdditionTest, AddsNegativeNumbers)
{
    const int expected = -5;
    const int actual = add(-2, -3);
    lesson::step("观察负数相加", {
        {"输入", "-2 + -3"}, {"期望", lesson::number(expected)}, {"实际", lesson::number(actual)},
    });
    EXPECT_EQ(expected, actual);
}
}
