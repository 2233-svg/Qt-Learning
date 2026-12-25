#include "lesson_trace.hpp"
#include <thread>

int main()
{
    int result = 0;
    const int input = @NODE_VALUE@;
    lesson::step("主线程 · 启动 worker 前", {{"输入", lesson::number(input)}, {"result", lesson::number(result)}});
    std::thread worker([&] {
        result = input * input;
        lesson::step("工作线程 · 写入平方", {{"result", lesson::number(result)}});
    });
    worker.join();
    // join 返回后，主线程才能安全读取 worker 写入的 result。
    lesson::step("主线程 · join 返回后读取", {{"result", lesson::number(result)}});
}
