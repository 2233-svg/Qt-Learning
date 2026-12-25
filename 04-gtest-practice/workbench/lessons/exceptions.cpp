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
    EXPECT_THROW(checkedSqrt(input), std::invalid_argument);
}
