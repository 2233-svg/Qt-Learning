#include "lesson_trace.hpp"
#include "practice/math.hpp"

int main()
{
    for (const std::string_view text : {"99", "bad"}) {
        int score = 0;
        const bool ok = practice::parse_score(text, score);
        lesson::step("调用库接口", {{"输入", std::string(text)}, {"成功", lesson::yes(ok)},
            {"结果", ok ? lesson::number(score) : "无结果"}});
    }
}
