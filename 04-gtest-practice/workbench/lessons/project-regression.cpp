#include <gtest/gtest.h>
#include "lesson_trace.hpp"

#include <charconv>
#include <optional>
#include <string_view>

std::optional<int> parseCount(std::string_view value)
{
    // 将真实失败的边界留给本节修复：只有整个输入均为十进制且在 [1, 20] 内才接受。
    int result = 0;
    const auto parsed = std::from_chars(value.data(), value.data() + value.size(), result);
    if (parsed.ec == std::errc{} && result >= 1 && result <= 20)
        return result;
    return std::nullopt;
}

TEST(ProjectRegression, KeepsValidCount)
{
    const auto parsed = parseCount("12");
    lesson::step("实际解析值", {{"输入", "12"}, {"实际", parsed ? lesson::number(*parsed) : "拒绝"}});
    EXPECT_EQ(parsed, 12);
}

TEST(ProjectRegression, RejectsTrailingText)
{
    const auto parsed = parseCount("12x");
    lesson::step("回归输入的实际处理结果", {{"输入", "12x"}, {"实际", parsed ? lesson::number(*parsed) : "拒绝"}});
    EXPECT_FALSE(parsed.has_value());
}
