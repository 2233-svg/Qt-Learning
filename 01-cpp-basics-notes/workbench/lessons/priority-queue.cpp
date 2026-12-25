#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <queue>

int main()
{
    std::priority_queue<int> values;
    values.push(9);
    values.push(3);
    values.push(5);
    lesson::step("最高优先级", {{"top", lesson::number(values.top())}});
    values.pop();
    lesson::step("取出后", {{"top", lesson::number(values.top())}});
}
