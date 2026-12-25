#include "lesson_trace.hpp"  // 把观察值送到右侧。

struct Card { int points; };

int main()
{
    Card source{8};
    Card target{2};
    lesson::step("赋值前", {{"source", lesson::number(source.points)}, {"target", lesson::number(target.points)}});
    target = source;
    lesson::step("赋值后", {{"source", lesson::number(source.points)}, {"target", lesson::number(target.points)}});
}
