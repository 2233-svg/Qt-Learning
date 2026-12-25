#include <gtest/gtest.h>
#include "lesson_trace.hpp"
#include <utility>

namespace {
class PositivityTest : public testing::TestWithParam<std::pair<int, bool>> {};

TEST_P(PositivityTest, MatchesExpectedResult)
{
    const auto [input, expected] = GetParam();
    const bool actual = input > 0;
    lesson::step("比较这一组参数", {
        {"输入", lesson::number(input)}, {"期望", lesson::yes(expected)}, {"实际", lesson::yes(actual)},
    });
    EXPECT_EQ(expected, actual);
}

INSTANTIATE_TEST_SUITE_P(Boundaries, PositivityTest, testing::Values(
    std::pair{2, true}, std::pair{1, true}, std::pair{0, false},
    std::pair{-1, false}, std::pair{-2, false}));
}
