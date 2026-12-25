#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <memory>

int main()
{
    auto first = std::make_shared<int>(7);
    {
        auto second = first;
        lesson::step("两个所有者", {{"计数", lesson::number(first.use_count())}});
    }
    lesson::step("内层结束", {{"计数", lesson::number(first.use_count())}, {"值", lesson::number(*first)}});
}
