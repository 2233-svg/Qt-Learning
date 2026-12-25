#include "concurrency_trace.hpp"
#include <future>

int main()
{
    const int input = 7;
    lesson::threadEvent("主线程", "运行中", "提交异步任务", {{"输入", lesson::number(input)}});
    auto result = std::async(std::launch::async, [input] {
        lesson::threadEvent("异步线程", "运行中", "计算结果");
        return input * 3;
    });
    lesson::threadEvent("主线程", "等待中", "调用 future.get()");
    const int value = result.get();
    lesson::threadEvent("主线程", "运行中", "取得结果", {{"future.get()", lesson::number(value)}});
}
