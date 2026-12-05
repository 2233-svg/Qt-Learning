#include "workflow.h"
#include <queue>
#include <unordered_map>
#include <unordered_set>
namespace agent {
PlanResult planWorkflow(const std::vector<WorkflowNode>& nodes)
{
    PlanResult result;
    std::unordered_map<std::string, std::size_t> indexById;
    indexById.reserve(nodes.size());
    for (std::size_t i = 0; i < nodes.size(); ++i) {
        const auto& id = nodes[i].id;
        if (id.empty()) { result.error = "Node ID must not be empty"; return result; }
        if (!indexById.emplace(id, i).second) {
            result.error = "Duplicate node ID: " + id; return result;
        }
    }
    std::vector<std::vector<std::size_t>> outgoing(nodes.size());
    std::vector<int> indegree(nodes.size(), 0);
    for (std::size_t i = 0; i < nodes.size(); ++i) {
        std::unordered_set<std::string> uniqueDependencies;
        for (const std::string& dependency : nodes[i].dependencies) {
            const auto found = indexById.find(dependency);
            if (found == indexById.end()) {
                result.error = "Unknown dependency: " + dependency; return result;
            }
            if (!uniqueDependencies.insert(dependency).second) continue;
            outgoing[found->second].push_back(i);
            ++indegree[i];
        }
    }
    struct ReadyItem { int priority; std::string id; std::size_t index; };
    struct LowerPriorityFirst {
        bool operator()(const ReadyItem& a, const ReadyItem& b) const {
            if (a.priority != b.priority) return a.priority < b.priority;
            return a.id > b.id;
        }
    };
    std::priority_queue<ReadyItem, std::vector<ReadyItem>, LowerPriorityFirst> ready;
    for (std::size_t i = 0; i < nodes.size(); ++i)
        if (indegree[i] == 0) ready.push({nodes[i].priority, nodes[i].id, i});
    while (!ready.empty()) {
        const ReadyItem item = ready.top(); ready.pop();
        result.ordered.push_back(nodes[item.index]);
        for (const std::size_t next : outgoing[item.index])
            if (--indegree[next] == 0)
                ready.push({nodes[next].priority, nodes[next].id, next});
    }
    if (result.ordered.size() != nodes.size()) {
        result.ordered.clear(); result.error = "Workflow contains a dependency cycle";
    }
    return result;
}
std::vector<WorkflowNode> demoWorkflow()
{
    return {
        {"toolchain", "检查 CMake 工具链（只读）", 10, {}},
        {"git", "读取 Git 工作区状态（只读）", 5, {}},
        {"summary", "生成本地运行摘要", 1, {"toolchain", "git"}}
    };
}
}
