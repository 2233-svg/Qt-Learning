// 学习目标：在线程边界使用 stop_token 并 join，观察停止的协作性。
// 动手实验：将 limit 改成 5，比较工作单元数。
// 运行前预测：request_stop 能强行打断任意一条指令吗？
// 验收：完成 3 个工作单元后收到停止请求并退出。

#include "lesson_trace.hpp"

#include <atomic>
#include <condition_variable>
#include <mutex>
#include <thread>

int main()
{
    std::atomic<int> processed{0};
    const int limit = 3;
    std::jthread worker([&](std::stop_token token) {
        // 只处理到这批数据的边界，随后等取消信号。wait 避免忙等。
        for (int index = 0; index < limit; ++index)
            lesson::step("完成一个工作单元", {{"编号", lesson::number(index + 1)}});
        processed.store(limit);
        processed.notify_one();
        std::mutex mutex;
        std::condition_variable_any stopped;
        std::unique_lock lock(mutex);
        stopped.wait(lock, token, [] { return false; });
        lesson::step("工作线程看到停止标志", {{"停止已请求", lesson::yes(token.stop_requested())}});
    });
    processed.wait(0);
    worker.request_stop();
    worker.join();
}
