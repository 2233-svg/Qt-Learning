#include "game/check.hpp"
#include "game/pathfinding.hpp"
#include <queue>

// Independent breadth-first oracle catches non-optimal A* routes on small maps.
int bfsDistance(const std::vector<std::string>& grid, int start, int goal) {
    const int w = static_cast<int>(grid[0].size()), h = static_cast<int>(grid.size());
    std::vector<int> distance(w * h, -1);
    std::queue<int> pending;
    pending.push(start); distance[start] = 0;
    while (!pending.empty()) {
        const int at = pending.front(); pending.pop();
        if (at == goal) return distance[at];
        for (int next = 0; next < w * h; ++next) {
            if (std::abs(at % w - next % w) + std::abs(at / w - next / w) != 1) continue;
            if (grid[next / w][next % w] == '#' || distance[next] >= 0) continue;
            distance[next] = distance[at] + 1; pending.push(next);
        }
    }
    return -1;
}
int main() {
    return game::run("04 A* routes", [] {
        using namespace game;
        std::vector<std::string> grid{".......", ".#####.", "...#...", "##...#.", "......."};
        auto path = findPath(grid, 0, 34);
        check(!path.empty() && path.front() == 0 && path.back() == 34, "route endpoints");
        check(static_cast<int>(path.size()) - 1 == bfsDistance(grid, 0, 34), "shortest route");
        for (std::size_t i = 1; i < path.size(); ++i) {
            const int a = path[i - 1], b = path[i];
            check(std::abs(a % 7 - b % 7) + std::abs(a / 7 - b / 7) == 1, "adjacent steps");
            check(grid[b / 7][b % 7] != '#', "walked through wall");
        }
        check(findPath({".#."}, 0, 2).empty(), "unreachable");
        check(findPath(grid, 8, 34).empty(), "blocked start");
        check(findPath(grid, -1, 34).empty(), "invalid id");
        check(findPath(grid, 0, 0).size() == 1, "already at target");
        // Exhaust all 3x3 maps with open endpoints, comparing reachability and cost.
        for (unsigned mask = 0; mask < 128; ++mask) {
            std::vector<std::string> small(3, "...");
            for (unsigned bit = 0; bit < 7; ++bit)
                if (mask & (1u << bit)) small[(bit + 1) / 3][(bit + 1) % 3] = '#';
            auto route = findPath(small, 0, 8);
            int expected = bfsDistance(small, 0, 8);
            check(expected < 0 ? route.empty() : static_cast<int>(route.size()) == expected + 1, "BFS oracle mismatch");
        }
        for (int id : path) grid[id / 7][id % 7] = '*';
        for (const auto& row : grid) std::cout << row << '\n';
    });
}
