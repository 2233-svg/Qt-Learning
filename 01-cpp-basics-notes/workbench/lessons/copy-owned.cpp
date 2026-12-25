#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <memory>

struct Box {
    std::unique_ptr<int> value;

    explicit Box(int input) : value(std::make_unique<int>(input)) {}
    Box(const Box& other) : value(std::make_unique<int>(*other.value)) {}
};

int main()
{
    const Box original(7);
    Box copy = original;
    *copy.value = 9;
    lesson::step("比对两份资源", {{"同一地址", lesson::yes(copy.value.get() == original.value.get())},
        {"原值", lesson::number(*original.value)}, {"副本", lesson::number(*copy.value)}});
}
