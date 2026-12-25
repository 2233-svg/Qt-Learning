#include "lesson_trace.hpp"  // 把观察值送到右侧。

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
