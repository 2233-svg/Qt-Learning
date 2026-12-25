// 学习目标：根据稳定 ID 查找并删除，避免把 ID 当下标。
// 动手实验：把 target 改成 99，观察列表是否变化。
// 运行前预测：删除 ID 2 以后，ID 3 应该变成 2 吗？
// 验收：默认删除 2，余下 ID 为 1 和 3。

#include "lesson_trace.hpp"

#include <algorithm>
struct Task{int id;std::string title;};
int main(){
    std::vector<Task> tasks{{1,"读书"},{2,"练习"},{3,"复盘"}};const int target=2;
    const auto found=std::find_if(tasks.begin(),tasks.end(),[&](const Task& task){return task.id==target;});
    const bool removed=found!=tasks.end();if(removed)tasks.erase(found);
    lesson::step("删除结果",{{"已删除",lesson::yes(removed)}});
    for(const auto& task:tasks)lesson::step("剩余任务",{{"ID",lesson::number(task.id)},{"标题",task.title}});
}
