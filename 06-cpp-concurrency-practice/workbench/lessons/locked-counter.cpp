// 学习目标：保护共享计数的整个更新，而非只保护读或写。
// 动手实验：把 repeats 改成 5，检查最终总数。
// 运行前预测：两个线程的顺序会固定吗？总和应固定吗？
// 验收：默认最终为 6，顺序可能不同。

#include "lesson_trace.hpp"

#include <mutex>
#include <thread>

int main()
{
    std::mutex mutex;
    int count = 0;
    const int repeats = 3;
    const auto worker = [&](const char* name) {
        for (int index = 0; index < repeats; ++index) {
            std::lock_guard lock(mutex);
            const int before = count;
            ++count;
            lesson::step("锁住读、改、写", {{"线程", name}, {"旧计数", lesson::number(before)},
                {"新计数", lesson::number(count)}});
        }
    };
    std::thread first(worker, "A");
    std::thread second(worker, "B");
    first.join();
    second.join();
    lesson::check(count == 2 * repeats, "两个线程都已结束", {{"总计", lesson::number(count)}});
}
