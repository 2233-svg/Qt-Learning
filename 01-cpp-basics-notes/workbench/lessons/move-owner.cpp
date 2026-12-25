// 学习目标：移动 unique_ptr 后检查两个指针再解引用。
// 动手实验：将 transfer 改成 false，观察哪个对象持有资源。
// 运行前预测：std::move 后谁负责释放那个 int？
// 验收：默认 first 为空，second 非空，值为 7。

#include "lesson_trace.hpp"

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
