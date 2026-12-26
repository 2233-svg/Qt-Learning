#include "trace_api.hpp"

#include <algorithm>
#include <functional>
#include <limits>
#include <queue>
#include <string>
#include <vector>

void plan(const std::vector<std::vector<trace::Edge>>& streets, const std::string& caption)
{
    constexpr int start = 0;
    constexpr int destination = 4;
    constexpr int infinity = std::numeric_limits<int>::max();
    std::vector<int> distance(streets.size(), infinity);
    std::vector<int> parent(streets.size(), -1);
    using Stop = std::pair<int, int>;
    std::priority_queue<Stop, std::vector<Stop>, std::greater<Stop>> open;
    distance[start] = 0;
    open.emplace(0, start);
    while (!open.empty()) {
        const auto [cost, node] = open.top();
        open.pop();
        if (cost != distance[node])
            continue;
        for (const auto& edge : streets[node]) {
            if (cost + edge.weight < distance[edge.to]) {
                distance[edge.to] = cost + edge.weight;
                parent[edge.to] = node;
                open.emplace(distance[edge.to], edge.to);
            }
        }
    }
    std::vector<int> route;
    if (distance[destination] != infinity) {
        for (int node = destination; node != -1; node = parent[node])
            route.push_back(node);
        std::reverse(route.begin(), route.end());
    }
    for (auto& cost : distance) {
        if (cost == infinity)
            cost = -1;
    }
    trace::graph(streets, destination, {}, {}, distance, caption, route, true, "分钟", true,
                 {}, {"仓库", "北门", "路口", "南门", "站点"});
}

int main()
{
    std::vector<std::vector<trace::Edge>> streets{
        {{1, 2}, {2, 5}}, {{4, 3}}, {{3, 1}}, {{4, 2}}, {}
    };
    plan(streets, "正常路网：显示从仓库到站点的最短路线");
    streets.at(1).clear();
    plan(streets, "北门道路封闭：画出实际改道路线");
}
