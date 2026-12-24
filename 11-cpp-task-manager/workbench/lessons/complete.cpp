#include "lesson_trace.hpp"

int main()
{
    struct Task { int id; bool done; };
    std::vector<Task> tasks{{1, false}, {2, false}};
    const int target = 2;
    for (auto& task : tasks) {
        if (task.id == target) task.done = true;
        lesson::step("检查任务", {{"ID", lesson::number(task.id)}, {"已完成", lesson::yes(task.done)}});
    }
}
