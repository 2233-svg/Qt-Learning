#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <functional>
#include <vector>

int main()
{
    std::vector<std::vector<trace::Edge>> graph(7);
    auto addEdge = [&](int first, int second) {
        graph[static_cast<std::size_t>(first)].push_back({second, 1});
        graph[static_cast<std::size_t>(second)].push_back({first, 1});
    };
    addEdge(0, 1);
    addEdge(0, 2);
    addEdge(1, 3);
    addEdge(2, 4);
    addEdge(5, 6);

    std::vector<bool> visited(graph.size(), false);
    std::vector<int> component(graph.size(), -1);
    std::vector<int> recursionStack;
    int componentCount = 0;
    std::function<void(int)> visit = [&](int node) {
        visited[static_cast<std::size_t>(node)] = true;
        component[static_cast<std::size_t>(node)] = componentCount;
        recursionStack.push_back(node);
        trace::graph(graph, node, visited, recursionStack, component,
                     "递归访问节点 " + std::to_string(node), {}, false,
                     "分量", false, "DFS 调用栈");
        for (const trace::Edge& edge : graph[static_cast<std::size_t>(node)]) {
            if (visited[static_cast<std::size_t>(edge.to)])
                continue;
            visit(edge.to);
        }
        recursionStack.pop_back();
    };

    for (int node = 0; node < static_cast<int>(graph.size()); ++node) {
        if (visited[static_cast<std::size_t>(node)])
            continue;
        ++componentCount;
        trace::graph(graph, node, visited, recursionStack, component,
                     "开始搜索第 " + std::to_string(componentCount) + " 个连通分量",
                     {}, false, "分量", false, "DFS 调用栈");
        visit(node);
    }
    trace::graph(graph, -1, visited, recursionStack, component,
                 "DFS 完成，共找到 " + std::to_string(componentCount)
                     + " 个连通分量", {}, false, "分量", false, "DFS 调用栈");
}
