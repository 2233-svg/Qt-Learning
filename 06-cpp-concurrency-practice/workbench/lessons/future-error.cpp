// 学习目标：让任务抛出异常，在 future.get 的调用者处理。
// 动手实验：把 reject 改成 false，再对照结果或异常。
// 运行前预测：工作线程抛出异常会从哪个调用点回到主线程？
// 验收：默认 get 抛出 invalid_argument，关闭 reject 后得到 12。

#include "concurrency_trace.hpp"

#include <future>
#include <stdexcept>
int main(){
    const bool reject=true;
    auto result=std::async(std::launch::async,[reject]{
        lesson::threadEvent("异步线程", "运行中", "检查任务输入");
        if(reject) {
            lesson::threadEvent("异步线程", "异常", "抛出 invalid_argument");
            throw std::invalid_argument("任务输入不合法");
        }
        return 12;
    });
    lesson::threadEvent("主线程", "等待中", "调用 future.get()");
    try {
        const int value=result.get();
        lesson::threadEvent("主线程", "运行中", "get 返回", {{"值",lesson::number(value)}});
    } catch (const std::invalid_argument& error) {
        lesson::threadEvent("主线程", "处理异常", "调用方捕获任务异常", {{"原因",error.what()}});
    }
}
