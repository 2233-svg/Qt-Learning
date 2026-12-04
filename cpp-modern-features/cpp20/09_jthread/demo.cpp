// 20.09 jthread / stop_token
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <atomic>
#include <condition_variable>
#include <mutex>
#include <thread>

#include "exercise.hpp"
#include "check.hpp"

namespace reference20 {
bool cooperative_stop() {
    std::atomic<bool> stopped{false};
    {
        std::jthread worker([&](std::stop_token token) {
            std::mutex mutex;
            std::condition_variable_any changed;
            std::unique_lock lock(mutex);
            changed.wait(lock, token, [] { return false; });
            stopped.store(token.stop_requested());
        });
        worker.request_stop();
    } // 析构自动 join；没有依赖 sleep 的时序假设。
    return stopped.load();
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "20.09", "jthread / stop_token", "请求停止并自动 join",
        [] { lesson_check::run(reference20::cooperative_stop); },
        [] { lesson_check::run(practice20::cooperative_stop); });
}