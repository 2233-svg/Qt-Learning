#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <stdexcept>

int validate(int count)
{
    if (count < 0)
        throw std::invalid_argument("count must be nonnegative");
    return count;
}

int main()
{
    int count = -1;
    try {
        lesson::step("正常返回", {{"count", lesson::number(validate(count))}});
    } catch (const std::invalid_argument& error) {
        lesson::step("调用者捕获异常", {{"原因", error.what()}});
    }
}
