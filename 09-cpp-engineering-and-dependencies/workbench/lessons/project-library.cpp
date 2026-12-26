#include "lesson_trace.hpp"
#include "practice/math.hpp"

#include <array>
#include <cstdint>
#include <limits>

int main()
{
    const std::array cases{"12", "30", "bad", "999"};
    std::int64_t sum = 0;
    int accepted = 0;
    for (const auto* input : cases) {
        int score = 0;
        if (practice::parse_score(input, score) && practice::checked_add(sum, score, sum)) {
            ++accepted;
            lesson::step("库消费方已累计有效分数", {{"输入", input}, {"累计", lesson::number(sum)}});
        } else {
            lesson::step("库消费方跳过无效输入", {{"输入", input}, {"保留累计", lesson::number(sum)}});
        }
    }
    const bool overflow = practice::checked_add(std::numeric_limits<std::int64_t>::max(), 1, sum);
    lesson::projectCheck("consumer", accepted == 2 && !overflow && sum == 42,
        "消费方只累计库接受的输入",
        {{"最终累计", lesson::number(sum)}, {"有效输入", lesson::number(accepted)}});
}
