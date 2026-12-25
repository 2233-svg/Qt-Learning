#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <vector>

int main()
{
    std::vector<int> values{3, 5, 8};
    const auto next = values.erase(values.begin() + 1);
    lesson::step("删除完成", {{"size", lesson::number(values.size())},
        {"下一项", next == values.end() ? "end" : lesson::number(*next)}});
}
