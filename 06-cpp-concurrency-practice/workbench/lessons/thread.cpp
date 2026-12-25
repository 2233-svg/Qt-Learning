#include "concurrency_trace.hpp"
#include <thread>

int main()
{
    int result = 0;
    const int input = @NODE_VALUE@;
    lesson::threadEvent("主线程", "运行中", "创建工作线程前", {{"输入", lesson::number(input)}});
    std::thread worker([&] {
        lesson::threadEvent("工作线程", "运行中", "开始计算平方");
        result = input * input;
        lesson::threadEvent("工作线程", "即将退出", "写入共享结果", {{"result", lesson::number(result)}});
    });
    lesson::threadEvent("主线程", "等待中", "调用 join()");
    worker.join();
    lesson::threadEvent("主线程", "运行中", "join 返回后读取共享结果", {{"result", lesson::number(result)}});
}
