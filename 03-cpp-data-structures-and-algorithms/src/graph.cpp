#include "demos.hpp"

#include "check.hpp"
#include <iostream>
#include <queue>
#include <vector>

namespace {
std::vector<int> bfs(const std::vector<std::vector<int>>& graph, int start) {
    std::vector<bool> seen(graph.size(), false); std::queue<int> q; std::vector<int> order;
    seen.at(static_cast<std::size_t>(start)) = true; q.push(start);
    while (!q.empty()) {
        const int v = q.front(); q.pop(); order.push_back(v);
        for (int next : graph.at(static_cast<std::size_t>(v)))
            if (!seen.at(static_cast<std::size_t>(next))) { seen[static_cast<std::size_t>(next)] = true; q.push(next); }
    }
    return order;
}
std::vector<int> shortest_unweighted(const std::vector<std::vector<int>>& graph, int start) {
    std::vector<int> dist(graph.size(), -1); std::queue<int> q;
    dist.at(static_cast<std::size_t>(start)) = 0; q.push(start);
    while (!q.empty()) { int v=q.front(); q.pop(); for(int n:graph[static_cast<std::size_t>(v)])
        if(dist[static_cast<std::size_t>(n)]==-1){dist[static_cast<std::size_t>(n)]=dist[static_cast<std::size_t>(v)]+1;q.push(n);} }
    return dist;
}
void run(std::ostream& out) {
    const std::vector<std::vector<int>> g{{1,2},{0,3},{0,3,4},{1,2},{2},{}};
    CHECK((bfs(g, 0) == std::vector<int>{0,1,2,3,4}));
    CHECK((shortest_unweighted(g, 0) == std::vector<int>{0,1,1,2,2,-1}));
    out << "图：邻接表 BFS 遍历和无权最短距离通过；复杂度 O(V+E)。\n";
}
}
namespace dsa { void demo_graph(std::ostream& out) { run(out); } }
