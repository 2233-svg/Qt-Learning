// 学习目标：保护共享计数的整个更新，而非只保护读或写。
// 动手实验：把 repeats 改成 5，检查最终总数。
// 运行前预测：两个线程的顺序会固定吗？总和应固定吗？
// 验收：默认最终为 6，顺序可能不同。

#include "concurrency_trace.hpp"

#include <mutex>
#include <thread>

int main()
{
    std::mutex mutex;
    int count = 0;
    const int repeats = 3;
    const auto worker = [&](const char* name) {
        for (int index = 0; index < repeats; ++index) {
            lesson::threadEvent(name, "等待中", "尝试获取互斥锁");
            std::lock_guard lock(mutex);
            const int before = count;
            ++count;
            lesson::threadEvent(name, "持锁中", "锁住读、改、写", {{"旧计数", lesson::number(before)},
                                {"新计数", lesson::number(count)}});
        }
        lesson::threadEvent(name, "即将退出", "更新完成，互斥锁已释放");
    };
    std::thread first(worker, "线程 A");
    std::thread second(worker, "线程 B");
    lesson::threadEvent("主线程", "等待中", "等待两个工作线程");
    first.join();
    second.join();
    lesson::threadEvent("主线程", "运行中", "两个线程都已结束", {{"总计", lesson::number(count)}},
                        count != 2 * repeats);
}
