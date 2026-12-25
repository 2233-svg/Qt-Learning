// 学习目标：用注入的记录器验证外部动作顺序。
// 动手实验：把 approved 改成 false，检查事件列表。
// 运行前预测：返回失败之前，哪些副作用可以发生？
// 验收：默认记录 charge、receipt；拒付时只记录 charge。

#include "lesson_trace.hpp"

#include <functional>
bool checkout(const std::function<bool()>& charge,const std::function<void()>& receipt){
    if(!charge())return false;
    receipt();return true;
}
int main(){
    std::vector<std::string> events;const bool approved=true;
    const bool ok=checkout([&]{events.push_back("charge");return approved;},[&]{events.push_back("receipt");});
    for(const auto& event:events)lesson::step("记录依赖调用",{{"事件",event}});
    lesson::step("结账结果",{{"成功",lesson::yes(ok)}});
}
