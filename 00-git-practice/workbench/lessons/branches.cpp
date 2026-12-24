#include "lesson_trace.hpp"

int main()
{
    std::vector<std::vector<trace::Edge>> history(3);
    history[1].push_back({0});
    trace::graph(history, 1, {}, {}, {}, "main 的新提交指向父提交", {}, true);
    const int featureParent = 0;
    history[2].push_back({featureParent});
    trace::graph(history, 2, {}, {}, {}, "feature 提交也指向自己的父提交", {}, true);
}
