// 学习目标：把有效访问和越界异常都作为明确行为。
// 动手实验：将 index 从 3 改成 2，比较走到哪个分支。
// 运行前预测：三个元素允许使用下标 3 吗？
// 验收：默认捕获越界；下标 2 读到 8。

#include "lesson_trace.hpp"

#include <stdexcept>

int main()
{
    const std::vector<int> numbers{3, 5, 8};
    const std::size_t index = 3;
    try {
        const auto value = numbers.at(index);
        lesson::step("读取成功", {{"下标", lesson::number(index)}, {"值", lesson::number(value)}});
    } catch (const std::out_of_range&) {
        lesson::step("捕获越界异常", {{"下标", lesson::number(index)}, {"元素数", lesson::number(numbers.size())}});
    }
}
