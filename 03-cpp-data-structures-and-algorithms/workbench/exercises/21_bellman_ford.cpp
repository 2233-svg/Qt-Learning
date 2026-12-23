#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <algorithm>
#include <vector>

int main()
{
    std::vector<std::vector<trace::Edge>> graph(5);
    auto addEdge = [&](int from, int to, int weight) {
        graph[static_cast<std::size_t>(from)].push_back({to, weight});
    };
    addEdge(0, 1, 4);
    addEdge(0, 2, 5);
    addEdge(1, 2, -2);
    addEdge(1, 3, 6);
    addEdge(2, 3, 3);
    addEdge(3, 4, 2);

    constexpr int source = 0;
    constexpr int target = 4;
    constexpr int infinity = 1'000'000'000;
    std::vector<int> distance(graph.size(), infinity);
    std::vector<int> previous(graph.size(), -1);
    std::vector<bool> reached(graph.size(), false);
    distance[source] = 0;
    reached[source] = true;
    trace::graph(graph, source, reached, {}, distance,
                 "初始化距离，Bellman-Ford 支持负权边", {}, true,
                 "距离", true, "松弛轮次");

    bool changed = false;
    for (int pass = 1; pass < static_cast<int>(graph.size()); ++pass) {
        changed = false;
        for (int from = 0; from < static_cast<int>(graph.size()); ++from) {
            if (distance[static_cast<std::size_t>(from)] == infinity)
                continue;
            for (const trace::Edge& edge : graph[static_cast<std::size_t>(from)]) {
                const int candidate = distance[static_cast<std::size_t>(from)] + edge.weight;
                if (candidate >= distance[static_cast<std::size_t>(edge.to)])
                    continue;
                distance[static_cast<std::size_t>(edge.to)] = candidate;
                previous[static_cast<std::size_t>(edge.to)] = from;
                reached[static_cast<std::size_t>(edge.to)] = true;
                changed = true;
                trace::graph(graph, edge.to, reached, {}, distance,
                             "第 " + std::to_string(pass) + " 轮：沿 "
                                 + std::to_string(from) + " → " + std::to_string(edge.to)
                                 + " 松弛，权重 " + std::to_string(edge.weight),
                             {}, true, "距离", true, "松弛轮次");
            }
        }
        if (!changed)
            break;
    }

    bool hasNegativeCycle = false;
    for (int from = 0; from < static_cast<int>(graph.size()); ++from) {
        if (distance[static_cast<std::size_t>(from)] == infinity)
            continue;
        for (const trace::Edge& edge : graph[static_cast<std::size_t>(from)]) {
            hasNegativeCycle |= distance[static_cast<std::size_t>(from)] + edge.weight
                < distance[static_cast<std::size_t>(edge.to)];
        }
    }

    std::vector<int> path;
    if (!hasNegativeCycle) {
        for (int node = target; node >= 0; node = previous[static_cast<std::size_t>(node)])
            path.push_back(node);
        std::reverse(path.begin(), path.end());
    }
    trace::graph(graph, hasNegativeCycle ? -1 : target, reached, {}, distance,
                 hasNegativeCycle ? "检测到从起点可达的负环"
                                  : "最短距离为 " + std::to_string(distance[target])
                                      + "；Bellman-Ford 可处理负边",
                 path, true, "距离", true, "松弛轮次");
    trace::emitMessage("Dijkstra 要求边权非负。存在负权边时用 Bellman-Ford，"
                       "并额外检查负环。");
}
