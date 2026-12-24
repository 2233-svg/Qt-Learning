#include "lesson_trace.hpp"

int main()
{
    struct Task { int id; std::string title; bool done; };
    std::vector<Task> tasks;
    lesson::step("启动", {{"数量", lesson::number(tasks.size())}});
    tasks.push_back({1, "读今天的练习", false});
    const auto& task = tasks.front();
    lesson::step("任务已添加", {{"ID", lesson::number(task.id)}, {"标题", task.title},
        {"已完成", lesson::yes(task.done)}});
}
