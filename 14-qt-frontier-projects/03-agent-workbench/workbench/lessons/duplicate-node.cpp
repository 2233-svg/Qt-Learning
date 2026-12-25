// 学习目标：用唯一 ID 标识节点，拒绝重复节点键。
// 动手实验：把第二个 ID 改成 b，保留相同标签。
// 运行前预测：两个相同标题可以是两项不同任务吗？
// 验收：默认重复 ID 被拒绝；不同 ID、同标签可以排序。

#include "lesson_trace.hpp"

#include "workflow.h"
int main(){
    const auto plan=agent::planWorkflow({{"a","相同标题",0,{}},{"a","相同标题",0,{}}});
    lesson::step("唯一性校验",{{"成功",lesson::yes(bool(plan))},{"原因",plan.error}});
}
