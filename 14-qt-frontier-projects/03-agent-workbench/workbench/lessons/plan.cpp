#include "lesson_trace.hpp"
#include "workflow.h"

int main()
{
    const int reportPriority = 1;
    const std::vector<agent::WorkflowNode> workflow{
        {"report", "输出报告", reportPriority, {"prepare"}}, {"prepare", "准备数据", 0, {}}};
    const auto result = agent::planWorkflow(workflow);
    if (!result) {
        lesson::step("规划失败", {{"原因", result.error}});
        return 1;
    }

    std::vector<std::string> names;
    std::vector<std::vector<trace::Edge>> edges(workflow.size());
    const auto indexOf = [&](const std::string& id) {
        return static_cast<int>(std::find_if(workflow.begin(), workflow.end(),
            [&](const auto& item) { return item.id == id; }) - workflow.begin());
    };
    for (const auto& node : workflow) {
        names.push_back(node.label);
        for (const auto& dependency : node.dependencies)
            edges[indexOf(dependency)].push_back({indexOf(node.id)});
    }

    std::vector<bool> scheduled(workflow.size());
    for (const auto& node : result.ordered) {
        const int current = indexOf(node.id);
        lesson::diagram("计划加入：" + node.label, names, edges, current, scheduled);
        scheduled[current] = true;
    }
}
