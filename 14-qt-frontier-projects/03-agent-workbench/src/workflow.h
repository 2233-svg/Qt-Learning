#pragma once
#include <string>
#include <vector>
namespace agent {
struct WorkflowNode {
    std::string id;
    std::string label;
    int priority = 0;
    std::vector<std::string> dependencies;
};
struct PlanResult {
    std::vector<WorkflowNode> ordered;
    std::string error;
    explicit operator bool() const { return error.empty(); }
};
PlanResult planWorkflow(const std::vector<WorkflowNode>& nodes);
std::vector<WorkflowNode> demoWorkflow();
}
