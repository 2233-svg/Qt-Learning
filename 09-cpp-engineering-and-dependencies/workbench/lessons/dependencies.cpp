#include "lesson_trace.hpp"

int main()
{
    std::vector<std::vector<trace::Edge>> dependencies(3);
    dependencies[0].push_back({1});
    trace::graph(dependencies, 1, {}, {}, {}, "0 源码 → 1 库", {}, true);
    dependencies[1].push_back({2});
    trace::graph(dependencies, 2, {}, {}, {}, "1 库 → 2 消费者", {}, true);
}
