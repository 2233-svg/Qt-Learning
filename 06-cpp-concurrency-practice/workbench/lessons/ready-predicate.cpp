// 学习目标：在同一把锁下读写状态，用谓词决定是否等待。
// 动手实验：将 publishFirst 改成 false，比较发布顺序。
// 运行前预测：消费者启动之前已经 notify，为什么仍能读到 7？
// 验收：两种顺序都读到 7，谓词为真时不再等待。

#include "lesson_trace.hpp"

#include <condition_variable>
#include <mutex>
#include <thread>

int main()
{
    std::mutex mutex;
    std::condition_variable changed;
    int data = 0;
    const bool publishFirst = true;
    const auto publish = [&] {
        std::lock_guard lock(mutex);
        data = 7;
        lesson::step("在锁内发布数据", {{"data", lesson::number(data)}});
        changed.notify_one();
    };
    if (publishFirst)
        publish();
    std::thread consumer([&] {
        std::unique_lock lock(mutex);
        changed.wait(lock, [&] { return data != 0; });
        lesson::step("谓词满足后读取", {{"读到", lesson::number(data)}});
    });
    if (!publishFirst)
        publish();
    consumer.join();
}
