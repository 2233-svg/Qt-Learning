#include "lesson_trace.hpp"

int main()
{
    std::vector<std::vector<trace::Edge>> history(2);
    // 这是提交关系的最小模型，编号对应下方三个提交名称。
    const std::vector<std::string> commits{"共同祖先", "main 提交", "feature 提交"};
    history[1].push_back({0});
    lesson::diagram("main 的新提交指向父提交", commits, history, 1);
    history.resize(3);
    const int featureParent = 0;
    history[2].push_back({featureParent});
    lesson::diagram("feature 提交也指向自己的父提交", commits, history, 2);
}
