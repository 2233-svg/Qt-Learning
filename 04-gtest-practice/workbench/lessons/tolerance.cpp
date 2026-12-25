#include <gtest/gtest.h>
#include "lesson_trace.hpp"
#include <cmath>

TEST(SquareRootTest, ChecksWithTolerance)
{
    const double expected = 1.414214;
    const double actual = std::sqrt(2.0);
    const double tolerance = 1e-6;
    lesson::step("比较绝对误差和容差", {
        {"期望", std::to_string(expected)}, {"实际", std::to_string(actual)},
        {"容差（按 1e-8 计）", lesson::number(std::llround(tolerance * 1e8))},
    });
    EXPECT_NEAR(expected, actual, tolerance);
}
