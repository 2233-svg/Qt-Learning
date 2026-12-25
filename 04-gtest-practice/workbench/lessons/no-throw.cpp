#include <gtest/gtest.h>
#include <cmath>
#include <stdexcept>

double checkedSqrt(double input)
{
    if (input < 0)
        throw std::invalid_argument("input must be nonnegative");
    return std::sqrt(input);
}

TEST(SquareRootTest, ReturnsValueForValidInput)
{
    double result = 0.0;
    ASSERT_NO_THROW(result = checkedSqrt(4.0));
    EXPECT_DOUBLE_EQ(2.0, result);
}
