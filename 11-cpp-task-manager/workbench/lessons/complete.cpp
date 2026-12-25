#include "task_trace.hpp"

int main()
{
    std::vector<lesson::TaskState> tasks{{1, "读题"}, {2, "做练习"}};
    const int target = @NODE_VALUE@;
    int changed = 0;
    lesson::taskBoard(tasks, "准备按稳定 ID 查找", {{"目标 ID", lesson::number(target)}});
    for (auto& task : tasks) {
        if (task.id == target) {
            task.done = true;
            ++changed;
        }
        lesson::taskBoard(tasks, "对照任务 ID", {{"正在检查的任务", lesson::number(task.id)},
            {"任务 1 已完成", lesson::yes(tasks[0].done)}, {"任务 2 已完成", lesson::yes(tasks[1].done)}}, task.id);
    }
    lesson::taskBoard(tasks, changed == 0 ? "没有找到该任务" : "目标任务已完成",
        {{"任务 1 已完成", lesson::yes(tasks[0].done)}, {"任务 2 已完成", lesson::yes(tasks[1].done)},
         {"实际修改数", lesson::number(changed)}});
}
