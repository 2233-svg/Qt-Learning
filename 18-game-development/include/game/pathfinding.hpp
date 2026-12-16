#pragma once
#include <algorithm>
#include <cmath>
#include <functional>
#include <limits>
#include <queue>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace game {
// Four-neighbour movement, unit edge cost, Manhattan heuristic.
inline std::vector<int> findPath(const std::vector<std::string>& grid, int start, int goal) {
    if (grid.empty() || grid.front().empty()) return {};
    const int width = static_cast<int>(grid.front().size());
    const int height = static_cast<int>(grid.size());
    for (const auto& row : grid)
        if (static_cast<int>(row.size()) != width) throw std::invalid_argument("ragged grid");
    const int count = width * height;
    auto valid = [&](int id) { return id >= 0 && id < count && grid[id / width][id % width] != '#'; };
    if (!valid(start) || !valid(goal)) return {};
    auto heuristic = [&](int id) { return std::abs(id % width - goal % width) + std::abs(id / width - goal / width); };
    using Node = std::pair<int, int>; // f score, cell id; id breaks ties deterministically.
    std::priority_queue<Node, std::vector<Node>, std::greater<Node>> open;
    std::vector<int> cost(count, std::numeric_limits<int>::max()), parent(count, -1);
    cost[start] = 0;
    open.push({heuristic(start), start});
    while (!open.empty()) {
        const auto [score, id] = open.top(); open.pop();
        if (score != cost[id] + heuristic(id)) continue; // stale queue entry
        if (id == goal) {
            std::vector<int> path;
            for (int at = goal; at != -1; at = parent[at]) path.push_back(at);
            std::reverse(path.begin(), path.end());
            return path;
        }
        const int x = id % width, y = id / width;
        for (const auto& [dx, dy] : {std::pair{1, 0}, {-1, 0}, {0, 1}, {0, -1}}) {
            const int nx = x + dx, ny = y + dy;
            if (nx < 0 || ny < 0 || nx >= width || ny >= height) continue;
            const int next = ny * width + nx;
            if (!valid(next) || cost[next] <= cost[id] + 1) continue;
            cost[next] = cost[id] + 1; parent[next] = id;
            open.push({cost[next] + heuristic(next), next});
        }
    }
    return {};
}
}
