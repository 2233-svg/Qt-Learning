#include "lesson_trace.hpp"

#include <gtest/gtest.h>

#include <string>
#include <utility>

namespace {
bool isPositive(int value)
{
    return value > 0;
}

class PositivityTest : public ::testing::TestWithParam<std::pair<int, bool>> {};

TEST_P(PositivityTest, MatchesExpectedResult)
{
    const auto [input, expected] = GetParam();
    const bool actual = isPositive(input);
    lesson::step("TEST_P 使用当前参数运行", {
        {"输入", lesson::number(input)},
        {"期望", lesson::yes(expected)},
        {"实际", lesson::yes(actual)},
    });

    EXPECT_EQ(expected, actual);
}

INSTANTIATE_TEST_SUITE_P(
    PositiveZeroAndNegative,
    PositivityTest,
    ::testing::Values(
        std::pair{2, true},
        std::pair{1, true},
        std::pair{0, false},
        std::pair{-1, false},
        std::pair{-2, false}),
    [](const ::testing::TestParamInfo<std::pair<int, bool>>& info) {
        const int input = info.param.first;
        return input < 0 ? "Negative_" + std::to_string(-input)
                         : "Input_" + std::to_string(input);
    });
} // namespace
