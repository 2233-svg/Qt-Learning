// 学习目标：在同一把锁下读写状态，用谓词决定是否等待。
// 动手实验：将 publishFirst 改成 false，比较发布顺序。
// 运行前预测：消费者启动之前已经 notify，为什么仍能读到 7？
// 验收：两种顺序都读到 7，谓词为真时不再等待。

#include "concurrency_trace.hpp"

#include <condition_variable>
#include <latch>
#include <mutex>
#include <thread>

int main()
{
    std::mutex mutex;
    std::condition_variable changed;
    int data = 0;
    const bool publishFirst = true;
    std::latch consumerReady(1);
    const auto publish = [&] {
        std::lock_guard lock(mutex);
        data = 7;
        lesson::threadEvent("主线程", "持锁中", "在锁内发布数据并通知", {{"data", lesson::number(data)}});
        changed.notify_one();
    };
    if (publishFirst)
        publish();
    std::thread consumer([&] {
        std::unique_lock lock(mutex);
        lesson::threadEvent("消费者", data == 0 ? "等待中" : "运行中",
                            data == 0 ? "谓词为假，调用 wait" : "谓词已为真，无需阻塞");
        consumerReady.count_down();
        changed.wait(lock, [&] { return data != 0; });
        lesson::threadEvent("消费者", "持锁中", "谓词满足后读取", {{"读到", lesson::number(data)}});
    });
    if (!publishFirst) {
        consumerReady.wait();
        publish();
    }
    consumer.join();
}
