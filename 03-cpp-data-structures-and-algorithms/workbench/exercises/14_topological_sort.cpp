#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <vector>

int main()
{
    std::vector<std::vector<trace::Edge>> graph(6);
    auto addEdge = [&](int from, int to) { graph[static_cast<std::size_t>(from)].push_back({to, 1}); };
    addEdge(0, 2);
    addEdge(1, 2);
    addEdge(1, 3);
    addEdge(2, 4);
    addEdge(3, 4);
    addEdge(4, 5);

    std::vector<int> indegree(graph.size(), 0);
    for (const auto& edges : graph)
        for (const trace::Edge& edge : edges)
            ++indegree[static_cast<std::size_t>(edge.to)];
    std::vector<bool> removed(graph.size(), false);
    std::vector<int> ready;
    for (int node = 0; node < static_cast<int>(graph.size()); ++node)
        if (indegree[static_cast<std::size_t>(node)] == 0)
            ready.push_back(node);

    trace::graph(graph, -1, removed, ready, indegree,
                 "入度为 0 的节点进入队列", {}, true, "入度", false, "待处理");
    std::vector<int> order;
    while (!ready.empty()) {
        const int current = ready.front();
        ready.erase(ready.begin());
        removed[static_cast<std::size_t>(current)] = true;
        order.push_back(current);
        trace::graph(graph, current, removed, ready, indegree,
                         "取出入度为 0 的节点并加入排序结果", {}, true,
                         "入度", false, "待处理");

        for (const trace::Edge& edge : graph[static_cast<std::size_t>(current)]) {
            --indegree[static_cast<std::size_t>(edge.to)];
            if (indegree[static_cast<std::size_t>(edge.to)] == 0)
                ready.push_back(edge.to);
            trace::graph(graph, edge.to, removed, ready, indegree,
                         "移除边 " + std::to_string(current) + " → "
                             + std::to_string(edge.to) + "，更新入度", {}, true,
                         "入度", false, "待处理");
        }
    }

    trace::graph(graph, -1, removed, ready, indegree,
                 "拓扑排序完成，共处理 " + std::to_string(order.size()) + " 个节点", {}, true,
                 "入度", false, "待处理");
}
