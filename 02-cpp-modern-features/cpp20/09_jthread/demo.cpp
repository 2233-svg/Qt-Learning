// 20.09 jthread / stop_token
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <atomic>
#include <condition_variable>
#include <mutex>
#include <thread>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference20 {
bool cooperative_stop() {
    // atomic<bool> 提供原子读写。工作线程用 store 设置结果，主线程用 load 读取。
    std::atomic<bool> stopped{false};
    {
        // jthread 把自己的 stop_token 传给接受它的任务。token 用于观察是否收到停止请求。
        std::jthread worker([&](std::stop_token token) {
            std::mutex mutex;
            std::condition_variable_any changed;
            // unique_lock 持有 mutex，wait 可以在等待期间释放它，唤醒后再拿回锁。
            std::unique_lock lock(mutex);
            // 这里的谓词始终为 false，所以等待会在收到停止请求后结束。
            changed.wait(lock, token, [] { return false; });
            stopped.store(token.stop_requested());
        });
        // request_stop 发出请求。任务通过支持 token 的 wait 感知请求并退出。
        worker.request_stop();
    } // 析构自动 join；没有依赖 sleep 的时序假设。
    return stopped.load();
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "20.09", "jthread / stop_token", "请求停止并自动 join",
        [] { lesson_check::run(reference20::cooperative_stop); },
        [] { lesson_check::run(practice20::cooperative_stop); });
}
