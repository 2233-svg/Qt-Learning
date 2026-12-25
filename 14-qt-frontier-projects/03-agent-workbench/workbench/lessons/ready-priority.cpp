// 学习目标：调用原规划器，对照独立节点优先级与依赖约束。
// 动手实验：将 bPriority 从 8 改成 0，观察前两项。
// 运行前预测：依赖未完成的最高优先级节点能插队吗？
// 验收：默认 b、a、c；c 必须等 a 完成。

#include "lesson_trace.hpp"

#include "workflow.h"
int main(){
    const int bPriority=8;
    const auto plan=agent::planWorkflow({{"a","准备",1,{}},{"b","独立工作",bPriority,{}},{"c","报告",100,{"a"}}});
    if(!plan)return 1;
    for(const auto& node:plan.ordered)lesson::step("计划顺序",{{"ID",node.id},{"优先级",lesson::number(node.priority)}});
}
