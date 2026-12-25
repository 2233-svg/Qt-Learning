// 学习目标：观察菱形依赖下，汇总节点等待所有前置。
// 动手实验：去掉 report 对 b 的依赖，比较可能的顺序。
// 运行前预测：完成其中一个依赖就能运行汇总吗？
// 验收：prepare 最先，report 最后，中间两个分支各执行一次。

#include "lesson_trace.hpp"

#include "workflow.h"
int main(){
    const auto plan=agent::planWorkflow({{"prepare","准备",0,{}},{"a","分支 A",1,{"prepare"}},
        {"b","分支 B",0,{"prepare"}},{"report","汇总",99,{"a","b"}}});
    if(!plan)return 1;
    for(const auto& node:plan.ordered)lesson::step("规划输出",{{"ID",node.id}});
}
