#include "lesson_trace.hpp"
#include "workflow.h"

int main()
{
    const std::string prerequisite = "missing";
    const auto result = agent::planWorkflow({
        {"report", "输出报告", 0, {prerequisite}}, {"prepare", "准备数据", 0, {}}});
    lesson::step(result ? "规划成功" : "依赖校验未通过",
        {{"报告依赖的 ID", prerequisite}, {"已提供的 ID", "report, prepare"},
         {"可规划", lesson::yes(bool(result))}, {"原因", result.error}});
}
