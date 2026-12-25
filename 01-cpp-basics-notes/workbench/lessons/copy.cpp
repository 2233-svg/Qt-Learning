// 学习目标：区分独立副本与指向原对象的引用。
// 动手实验：将 editAlias 改成 true，比较两个标题。
// 运行前预测：selected 是别名还是第三份副本？
// 验收：默认只改 copy；切换后只改 source。

#include "lesson_trace.hpp"

struct Record { std::string title; };

int main()
{
    Record source{"原记录"};
    Record copy = source;
    const bool editAlias = false;
    Record& selected = editAlias ? source : copy;
    selected.title = "修改后的标题";
    lesson::step("对照原对象与副本", {{"source.title", source.title}, {"copy.title", copy.title},
        {"选中对象是 source", lesson::yes(&selected == &source)}});
}
