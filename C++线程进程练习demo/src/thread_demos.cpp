#include "demos.hpp"
#include "thread_pool.hpp"

#include <array>
#include <atomic>
#include <chrono>
#include <condition_variable>
#include <functional>
#include <future>
#include <iostream>
#include <mutex>
#include <queue>
#include <stdexcept>
#include <string>
#include <thread>
#include <vector>

using namespace std::chrono_literals;

namespace {
void thread_demo() {
    std::cout << "\n[thread] std::thread 启动、传参、join\n";
    auto greet = [](std::string name, int count) {
        for (int i = 0; i < count; ++i) std::cout << "  worker: hello " << name << " #" << i + 1 << '\n';
    };
    std::thread worker(greet, "C++", 3);
    worker.join(); // join 前不能让线程对象析构，否则会 terminate。
    std::cout << "  主线程确认 worker 已结束\n";
}

void sync_demo() {
    std::cout << "\n[sync] mutex、atomic 与数据竞争\n";
    constexpr int thread_count = 4, increments = 100000;
    long long protected_count = 0;
    std::atomic<long long> atomic_count{0};
    std::mutex mutex;
    std::vector<std::thread> workers;
    for (int i = 0; i < thread_count; ++i) {
        workers.emplace_back([&] {
            for (int n = 0; n < increments; ++n) {
                { std::lock_guard lock(mutex); ++protected_count; }
                atomic_count.fetch_add(1, std::memory_order_relaxed);
            }
        });
    }
    for (auto& worker : workers) worker.join();
    std::cout << "  mutex 结果=" << protected_count << ", atomic 结果=" << atomic_count << '\n';
    std::cout << "  提醒：把锁移除后 protected_count 存在数据竞争，结果不可靠。\n";
}

void cv_demo() {
    std::cout << "\n[cv] condition_variable 有界队列（生产者/消费者）\n";
    std::mutex mutex;
    std::condition_variable changed;
    std::queue<int> queue;
    constexpr int total = 8, capacity = 3;
    bool done = false;
    std::thread consumer([&] {
        for (;;) {
            std::unique_lock lock(mutex);
            changed.wait(lock, [&] { return !queue.empty() || done; });
            if (queue.empty() && done) break;
            int value = queue.front(); queue.pop();
            std::cout << "  消费 " << value << '\n';
            lock.unlock();
            changed.notify_all();
        }
    });
    std::thread producer([&] {
        for (int i = 1; i <= total; ++i) {
            std::unique_lock lock(mutex);
            changed.wait(lock, [&] { return static_cast<int>(queue.size()) < capacity; });
            queue.push(i);
            std::cout << "  生产 " << i << '\n';
            lock.unlock();
            changed.notify_all();
        }
        { std::lock_guard lock(mutex); done = true; }
        changed.notify_all();
    });
    producer.join(); consumer.join();
}

void future_demo() {
    std::cout << "\n[future] std::async 返回值与异常传递\n";
    auto answer = std::async(std::launch::async, [] {
        std::this_thread::sleep_for(80ms);
        return 6 * 7;
    });
    std::cout << "  计算结果=" << answer.get() << '\n';
    auto failed = std::async(std::launch::async, []() -> int { throw std::runtime_error("示例异常"); });
    try { (void)failed.get(); }
    catch (const std::exception& e) { std::cout << "  get() 捕获异步异常: " << e.what() << '\n'; }
}

void jthread_demo() {
    std::cout << "\n[jthread] std::jthread + stop_token 协作式停止\n";
    std::jthread worker([](std::stop_token stop) {
        int tick = 0;
        while (!stop.stop_requested()) {
            std::cout << "  工作中 " << ++tick << '\n';
            std::this_thread::sleep_for(40ms);
        }
        std::cout << "  收到停止请求，安全退出\n";
    });
    std::this_thread::sleep_for(130ms);
    worker.request_stop();
    // jthread 析构会请求停止并 join；停止仍需线程函数主动检查 token。
}

void pool_demo() {
    std::cout << "\n[pool] 线程池提交任务、future 收集结果\n";
    ThreadPool pool(3);
    std::vector<std::future<int>> results;
    for (int i = 1; i <= 6; ++i) results.push_back(pool.submit([i] { return i * i; }));
    for (auto& result : results) std::cout << "  平方=" << result.get() << '\n';
}
}

void run_threads_demo(const char* name) {
    const std::string demo = name;
    if (demo == "thread") return thread_demo();
    if (demo == "sync") return sync_demo();
    if (demo == "cv") return cv_demo();
    if (demo == "future") return future_demo();
    if (demo == "jthread") return jthread_demo();
    if (demo == "pool") return pool_demo();
    std::cerr << "未知命令: " << demo << "（运行 list 查看选项）\n";
}
