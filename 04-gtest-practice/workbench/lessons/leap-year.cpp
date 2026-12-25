#include <gtest/gtest.h>
#include <utility>

bool isLeapYear(int year)
{
    return year % 400 == 0 || (year % 4 == 0 && year % 100 != 0);
}

class LeapYearTest : public testing::TestWithParam<std::pair<int, bool>> {};

TEST_P(LeapYearTest, ChecksCalendarRule)
{
    const auto [year, expected] = GetParam();
    EXPECT_EQ(expected, isLeapYear(year));
}

INSTANTIATE_TEST_SUITE_P(Years, LeapYearTest, testing::Values(
    std::pair{1900, false}, std::pair{2000, true},
    std::pair{2023, false}, std::pair{2024, true}));
