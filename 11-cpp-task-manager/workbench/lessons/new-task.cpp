#include "task_trace.hpp"

int main()
{
    std::vector<lesson::TaskState> tasks;
    lesson::taskBoard(tasks, "启动", {{"数量", lesson::number(tasks.size())}});
    tasks.push_back({1, "读今天的练习", false});
    const auto& task = tasks.front();
    lesson::taskBoard(tasks, "任务已添加", {{"ID", lesson::number(task.id)}, {"标题", task.title},
        {"已完成", lesson::yes(task.done)}}, task.id);
}
