#include "trace_api.hpp"
#include <vector>

int main()
{
    // graph[0] 保存从顶点 0 出发的边，Edge 里的第一个值是终点编号。
    std::vector<std::vector<trace::Edge>> graph(3);
    trace::graph(graph, -1, {}, {}, {}, "三个顶点，尚无边", {}, true);

    graph[0].push_back({1});
    trace::graph(graph, 0, {}, {}, {}, "添加 0 到 1 的有向边", {}, true);

    graph[0].push_back({2});
    trace::graph(graph, 0, {}, {}, {}, "添加从 0 出发的第二条有向边", {}, true);
}
