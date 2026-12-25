#include "lesson_trace.hpp"

#include <gtest/gtest.h>
#include <cmath>
#include <stdexcept>

double checkedSqrt(double input)
{
    if (input < 0)
        throw std::invalid_argument("input must be nonnegative");
    return std::sqrt(input);
}

TEST(SquareRootTest, RejectsNegativeInput)
{
    const double input = -1.0;
    SCOPED_TRACE(testing::Message() << "input = " << input);
    lesson::step("验证异常类型", {{"输入", std::to_string(input)}, {"期望异常", "std::invalid_argument"}});
    EXPECT_THROW(checkedSqrt(input), std::invalid_argument);
}

TEST(SquareRootTest, ChecksWithTolerance)
{
    double actual = 0;
    ASSERT_NO_THROW(actual = checkedSqrt(2.0));
    lesson::step("用容差比较浮点结果", {{"输入", "2"}, {"实际", std::to_string(actual)}});
    EXPECT_NEAR(1.414214, actual, 0.000001);
}
