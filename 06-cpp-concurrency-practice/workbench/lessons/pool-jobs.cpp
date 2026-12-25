// 学习目标：实际调用固定线程池，从对应 future 取回结果。
// 动手实验：将 secondInput 改成 8，比较两个结果。
// 运行前预测：先提交的任务是否一定先完成？
// 验收：默认得到 9 和 36；结果属于各自的 future。

#include "concurrency_trace.hpp"
#include "thread_pool.hpp"

int main()
{
    ThreadPool pool(2);
    const int secondInput = 6;
    const auto square = [](const char* task, int input) {
        lesson::threadEvent("线程池 worker", "运行中", task, {{"输入", lesson::number(input)}});
        const int result = input * input;
        lesson::threadEvent("线程池 worker", "任务完成", task, {{"结果", lesson::number(result)}});
        return result;
    };
    auto first = pool.submit(square, "任务 A", 3);
    auto second = pool.submit(square, "任务 B", secondInput);
    lesson::threadEvent("主线程", "等待中", "等待各个 future");
    const int firstResult = first.get();
    lesson::threadEvent("主线程", "运行中", "提交后分别取结果", {{"第一个任务", lesson::number(firstResult)},
        {"第二个任务", lesson::number(second.get())}});
}
