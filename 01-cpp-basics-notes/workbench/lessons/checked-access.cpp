#include "lesson_trace.hpp"  // 把观察值送到右侧。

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
