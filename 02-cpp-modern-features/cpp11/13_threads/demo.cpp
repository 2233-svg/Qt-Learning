// 11.13 线程与互斥锁
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <mutex>
#include <thread>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
int threaded_count() {
    int count = 0;
    std::mutex mutex;
    // [&] 让两个线程借用同一个 count 和 mutex。互斥锁用来保护这里对共享计数的访问。
    auto work = [&] {
        // lock_guard 构造时加锁，每轮循环结束时自动解锁，保证同一时刻只有一个线程执行 ++count。
        for (int i = 0; i < 1000; ++i) { std::lock_guard<std::mutex> lock(mutex); ++count; }
    };
    // 构造 thread 会启动 work。join 等线程执行完再继续，读取 count 时两个线程都已结束。
    std::thread first(work), second(work);
    first.join(); second.join();
    return count;
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "11.13", "线程与互斥锁", "两个线程计数，最终固定为 2000",
        [] { lesson_check::run(reference11::threaded_count); },
        [] { lesson_check::run(practice11::threaded_count); });
}
