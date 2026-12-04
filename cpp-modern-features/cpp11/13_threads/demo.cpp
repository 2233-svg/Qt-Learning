// 11.13 线程与互斥锁
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <mutex>
#include <thread>

#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
int threaded_count() {
    int count = 0;
    std::mutex mutex;
    auto work = [&] {
        for (int i = 0; i < 1000; ++i) { std::lock_guard<std::mutex> lock(mutex); ++count; }
    };
    std::thread first(work), second(work);
    first.join(); second.join();
    return count;
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "11.13", "线程与互斥锁", "两个线程计数，最终固定为 2000",
        [] { lesson_check::run(reference11::threaded_count); },
        [] { lesson_check::run(practice11::threaded_count); });
}