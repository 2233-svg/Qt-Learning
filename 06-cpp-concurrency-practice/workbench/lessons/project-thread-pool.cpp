#include "concurrency_trace.hpp"
#include "thread_pool.hpp"

#include <future>
#include <numeric>
#include <stdexcept>
#include <vector>

int main()
{
    const int workers = 2;
    ThreadPool pool(workers);
    std::vector<std::future<int>> reads;
    for (int item : {4, 7, 10}) {
        reads.push_back(pool.submit([item] {
            lesson::threadEvent("工作线程", "运行中", "计算一个队列任务",
                                {{"输入", lesson::number(item)}});
            return item * item;
        }));
    }
    auto failing = pool.submit([]() -> int { throw std::runtime_error("任务失败"); });
    int sum = 0;
    for (auto& read : reads)
        sum += read.get();
    bool caught = false;
    try { (void)failing.get(); } catch (const std::runtime_error&) { caught = true; }
    auto next = pool.submit([] { return 5; });
    const int nextValue = next.get();
    lesson::projectCheck("drained", sum == 165 && caught && nextValue == 5,
        "一个任务抛异常，线程池仍处理后续任务",
        {{"三次任务的实际合计", lesson::number(sum)}, {"后续结果", lesson::number(nextValue)}});
}
