#include "lesson_trace.hpp"
#include "workflow.h"

int main()
{
    const auto result = agent::planWorkflow({
        {"report", "报告", 1, {"prepare"}}, {"prepare", "准备", 0, {}}});
    if (!result) return 1;
    for (const auto& node : result.ordered)
        lesson::step("预览顺序", {{"ID", node.id}, {"节点", node.label}});
}
