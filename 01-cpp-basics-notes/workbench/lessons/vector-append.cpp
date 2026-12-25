#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <vector>

int main()
{
    std::vector<int> values{3, 5};
    lesson::step("追加前", {{"size", lesson::number(values.size())}, {"尾部", lesson::number(values.back())}});
    values.push_back(8);
    lesson::step("追加后", {{"size", lesson::number(values.size())}, {"尾部", lesson::number(values.back())}});
}
