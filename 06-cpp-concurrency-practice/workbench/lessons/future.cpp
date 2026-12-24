#include "lesson_trace.hpp"
#include <future>

int main()
{
    const int input = 7;
    auto result = std::async(std::launch::async, [input] { return input * 3; });
    lesson::step("提交任务", {{"输入", lesson::number(input)}});
    lesson::step("取得结果", {{"future.get()", lesson::number(result.get())}});
}
