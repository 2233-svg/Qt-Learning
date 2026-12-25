// 学习目标：根据稳定 ID 查找并删除，避免把 ID 当下标。
// 动手实验：把 target 改成 99，观察列表是否变化。
// 运行前预测：删除 ID 2 以后，ID 3 应该变成 2 吗？
// 验收：默认删除 2，余下 ID 为 1 和 3。

#include "task_trace.hpp"

#include <algorithm>
int main(){
    std::vector<lesson::TaskState> tasks{{1,"读书"},{2,"练习"},{3,"复盘"}};const int target=2;
    lesson::taskBoard(tasks, "删除前的正式列表", {{"目标 ID", lesson::number(target)}}, target);
    const auto found=std::find_if(tasks.begin(),tasks.end(),[&](const auto& task){return task.id==target;});
    const bool removed=found!=tasks.end();if(removed)tasks.erase(found);
    lesson::taskBoard(tasks, "删除结果", {{"已删除",lesson::yes(removed)}});
    for(const auto& task:tasks)lesson::taskBoard(tasks, "剩余任务", {{"ID",lesson::number(task.id)},{"标题",task.title}}, task.id);
}
