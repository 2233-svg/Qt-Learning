#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <algorithm>
#include <limits>
#include <vector>

int main()
{
    std::vector<std::vector<trace::Edge>> graph(6);
    auto addUndirectedEdge = [&](int first, int second, int weight) {
        graph[static_cast<std::size_t>(first)].push_back({second, weight});
        graph[static_cast<std::size_t>(second)].push_back({first, weight});
    };
    addUndirectedEdge(0, 1, 7);
    addUndirectedEdge(0, 2, 9);
    addUndirectedEdge(0, 5, 14);
    addUndirectedEdge(1, 2, 10);
    addUndirectedEdge(1, 3, 15);
    addUndirectedEdge(2, 3, 11);
    addUndirectedEdge(2, 5, 2);
    addUndirectedEdge(3, 4, 6);
    addUndirectedEdge(4, 5, 9);

    constexpr int start = 0;
    constexpr int target = 4;
    constexpr int infinity = std::numeric_limits<int>::max() / 4;
    std::vector<int> distance(graph.size(), infinity);
    std::vector<int> previous(graph.size(), -1);
    std::vector<bool> settled(graph.size(), false);
    distance[start] = 0;
    trace::graph(graph, start, settled, {}, distance, "起点距离设为 0", {}, false,
                 "距离", true);

    for (std::size_t step = 0; step < graph.size(); ++step) {
        int current = -1;
        for (int node = 0; node < static_cast<int>(graph.size()); ++node) {
            if (!settled[static_cast<std::size_t>(node)]
                && (current < 0 || distance[static_cast<std::size_t>(node)]
                    < distance[static_cast<std::size_t>(current)]))
                current = node;
        }
        if (current < 0 || distance[static_cast<std::size_t>(current)] == infinity)
            break;

        settled[static_cast<std::size_t>(current)] = true;
        trace::graph(graph, current, settled, {}, distance,
                     "确定当前未处理节点的最短距离", {}, false, "距离", true);
        for (const trace::Edge& edge : graph[static_cast<std::size_t>(current)]) {
            const int candidate = distance[static_cast<std::size_t>(current)] + edge.weight;
            if (candidate < distance[static_cast<std::size_t>(edge.to)]) {
                distance[static_cast<std::size_t>(edge.to)] = candidate;
                previous[static_cast<std::size_t>(edge.to)] = current;
                trace::graph(graph, edge.to, settled, {}, distance,
                             "经节点 " + std::to_string(current) + " 更新距离为 "
                                 + std::to_string(candidate), {}, false, "距离", true);
            }
        }
    }

    std::vector<int> path;
    for (int node = target; node >= 0; node = previous[static_cast<std::size_t>(node)])
        path.push_back(node);
    std::reverse(path.begin(), path.end());
    std::vector<int> visibleDistances = distance;
    for (int& value : visibleDistances)
        if (value == infinity)
            value = -1;
    trace::graph(graph, target, settled, {}, visibleDistances,
                 "最短距离为 " + std::to_string(visibleDistances[target]), path,
                 false, "距离", true);
}
