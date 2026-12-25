#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <stack>

int main()
{
    std::stack<int> values;
    values.push(3);
    values.push(5);
    lesson::step("弹出前", {{"栈顶", lesson::number(values.top())}});
    values.pop();
    lesson::step("弹出后", {{"栈顶", lesson::number(values.top())}});
}
