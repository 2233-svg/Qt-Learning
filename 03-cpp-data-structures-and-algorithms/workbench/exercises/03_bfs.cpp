#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <queue>
#include <vector>

int main()
{
    // 邻接表保存每个顶点可以直接到达的邻居。
    const std::vector<std::vector<trace::Edge>> graph{
        {{1, 1}, {2, 1}}, {{0, 1}, {3, 1}}, {{0, 1}, {3, 1}, {4, 1}},
        {{1, 1}, {2, 1}}, {{2, 1}}, {}};
    std::vector<bool> visited(graph.size(), false);
    std::vector<int> distance(graph.size(), -1);
    std::queue<int> queue;

    constexpr int start = 0;
    visited[start] = true;
    distance[start] = 0;
    queue.push(start);
    auto pending = [&] {
        std::vector<int> items;
        for (std::queue<int> copy = queue; !copy.empty(); copy.pop())
            items.push_back(copy.front());
        return items;
    };
    trace::graph(graph, start, visited, pending(), distance,
                 "起点标记已访问并进入队列", {}, false, "步数", false, "队列");

    while (!queue.empty()) {
        const int current = queue.front();
        queue.pop();
        trace::graph(graph, current, visited, pending(), distance,
                     "取出队头节点并检查它的邻居", {}, false, "步数");
        for (const trace::Edge& edge : graph[static_cast<std::size_t>(current)]) {
            if (visited[static_cast<std::size_t>(edge.to)]) {
                trace::graph(graph, current, visited, pending(), distance,
                             "邻居已访问，跳过", {}, false, "步数");
                continue;
            }
            visited[static_cast<std::size_t>(edge.to)] = true;
            distance[static_cast<std::size_t>(edge.to)]
                = distance[static_cast<std::size_t>(current)] + 1;
            queue.push(edge.to);
            trace::graph(graph, edge.to, visited, pending(), distance,
                         "发现新邻居并入队", {}, false, "步数");
        }
    }

    trace::graph(graph, -1, visited, pending(), distance,
                 "BFS 完成，距离表示最少边数", {}, false, "步数");
}
