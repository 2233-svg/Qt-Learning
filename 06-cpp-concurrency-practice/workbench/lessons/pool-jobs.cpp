// 学习目标：实际调用固定线程池，从对应 future 取回结果。
// 动手实验：将 secondInput 改成 8，比较两个结果。
// 运行前预测：先提交的任务是否一定先完成？
// 验收：默认得到 9 和 36；结果属于各自的 future。

#include "lesson_trace.hpp"
#include "thread_pool.hpp"

int main()
{
    ThreadPool pool(2);
    const int secondInput = 6;
    auto first = pool.submit([] { return 3 * 3; });
    auto second = pool.submit([secondInput] { return secondInput * secondInput; });
    lesson::step("提交后分别取结果", {{"第一个任务", lesson::number(first.get())},
        {"第二个任务", lesson::number(second.get())}});
}
