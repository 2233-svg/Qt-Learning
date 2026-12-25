#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <memory>

int main()
{
    auto first = std::make_unique<int>(7);
    const bool transfer = true;
    std::unique_ptr<int> second;
    if (transfer)
        second = std::move(first);
    lesson::step("核对两个所有者", {{"first 非空", lesson::yes(bool(first))},
        {"second 非空", lesson::yes(bool(second))},
        {"值", lesson::number(first ? *first : *second)}});
}
