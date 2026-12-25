#include "lesson_trace.hpp"

int main()
{
    struct Task { int id; bool done; };
    std::vector<Task> tasks{{1, false}, {2, false}};
    const int target = @NODE_VALUE@;
    int changed = 0;
    for (auto& task : tasks) {
        if (task.id == target) {
            task.done = true;
            ++changed;
        }
        lesson::step("对照任务 ID", {{"正在检查的任务", lesson::number(task.id)},
            {"任务 1 已完成", lesson::yes(tasks[0].done)}, {"任务 2 已完成", lesson::yes(tasks[1].done)}});
    }
    lesson::step(changed == 0 ? "没有找到该任务" : "目标任务已完成",
        {{"任务 1 已完成", lesson::yes(tasks[0].done)}, {"任务 2 已完成", lesson::yes(tasks[1].done)},
         {"实际修改数", lesson::number(changed)}});
}
