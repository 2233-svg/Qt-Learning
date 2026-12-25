// 学习目标：让任务抛出异常，在 future.get 的调用者处理。
// 动手实验：把 reject 改成 false，再对照结果或异常。
// 运行前预测：工作线程抛出异常会从哪个调用点回到主线程？
// 验收：默认 get 抛出 invalid_argument，关闭 reject 后得到 12。

#include "lesson_trace.hpp"

#include <future>
#include <stdexcept>
int main(){
    const bool reject=true;
    auto result=std::async(std::launch::async,[reject]{
        if(reject)throw std::invalid_argument("任务输入不合法");
        return 12;
    });
    try{const int value=result.get();lesson::step("get 返回",{{"值",lesson::number(value)}});}
    catch(const std::invalid_argument& error){lesson::step("调用方捕获任务异常",{{"原因",error.what()}});}
}
