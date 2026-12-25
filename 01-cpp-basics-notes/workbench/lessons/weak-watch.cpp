#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <memory>

int main()
{
    auto owner = std::make_shared<int>(7);
    std::weak_ptr<int> watch = owner;
    lesson::step("所有者存在", {{"可获取", lesson::yes(bool(watch.lock()))}});
    owner.reset();
    lesson::step("再次尝试", {{"可获取", lesson::yes(bool(watch.lock()))}});
}
