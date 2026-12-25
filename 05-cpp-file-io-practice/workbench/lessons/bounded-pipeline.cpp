#include "file_trace.hpp"

#include <condition_variable>
#include <fstream>
#include <mutex>
#include <queue>
#include <thread>

int main()
{
    constexpr std::size_t capacity = 2;
    static_assert(capacity > 0);
    std::mutex mutex;
    std::condition_variable changed;
    std::queue<int> pending;
    bool done = false;
    std::ofstream destination("pipeline.txt");
    if (!destination)
        return 1;

    std::thread producer([&] {
        for (int value : {10, 20, 30, 40}) {
            std::unique_lock lock(mutex);
            changed.wait(lock, [&] { return pending.size() < capacity; });
            pending.push(value);
            lesson::fileEvent("queue", "待写队列", "生产者入队", {{"值", lesson::number(value)},
                {"队列占用", lesson::number(pending.size())}, {"容量", lesson::number(capacity)}});
            changed.notify_one();
        }
        std::lock_guard lock(mutex);
        done = true;
        changed.notify_one();
    });

    for (;;) {
        std::unique_lock lock(mutex);
        changed.wait(lock, [&] { return !pending.empty() || done; });
        if (pending.empty())
            break;
        const int value = pending.front();
        pending.pop();
        lesson::fileEvent("copy", "待写队列", "写入端取下一项", {{"值", lesson::number(value)},
            {"队列占用", lesson::number(pending.size())}, {"容量", lesson::number(capacity)}}, {}, false, "pipeline.txt");
        lock.unlock();
        changed.notify_one();
        destination << value << '\n';
    }
    producer.join();
    destination.close();
    return destination ? 0 : 1;
}
