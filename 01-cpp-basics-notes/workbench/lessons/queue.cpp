#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <queue>

int main()
{
    std::queue<int> values;
    values.push(3);
    values.push(5);
    lesson::step("出队前", {{"队头", lesson::number(values.front())}, {"队尾", lesson::number(values.back())}});
    values.pop();
    lesson::step("出队后", {{"队头", lesson::number(values.front())}});
}
