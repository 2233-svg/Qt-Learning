// 学习目标：调用原规划器区分依赖存在和依赖可完成。
// 动手实验：移除 b 的依赖 a，观察计划恢复。
// 运行前预测：两个名字都存在，为什么仍不能安排？
// 验收：默认报告环；移除一条依赖后可以完成。

#include "lesson_trace.hpp"

#include "workflow.h"
int main(){
    const auto plan=agent::planWorkflow({{"a","A",0,{"b"}},{"b","B",0,{"a"}}});
    lesson::step("检查依赖环",{{"成功",lesson::yes(bool(plan))},{"原因",plan.error},
        {"已排序数",lesson::number(plan.ordered.size())}});
}
