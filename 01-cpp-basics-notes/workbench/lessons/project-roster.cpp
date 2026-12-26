#include "lesson_trace.hpp"

#include <algorithm>
#include <map>
#include <string>
#include <vector>

struct Task {
    int id;
    std::string title;
    bool done;
};

void publish(const std::map<int, Task>& tasks, const std::string& title)
{
    for (const auto& [id, entry] : tasks)
        lesson::step(title, {{"任务 ID", lesson::number(id)}, {"标题", entry.title}, {"完成", lesson::yes(entry.done)}});
}

int main()
{
    std::map<int, Task> tasks{{1, {1, "读取作业", false}}, {2, {2, "复习类与容器", false}}};
    publish(tasks, "开始时的任务记录");
    if (auto task = tasks.find(2); task != tasks.end())
        task->second.done = true;
    tasks.erase(1);
    const auto [_, inserted] = tasks.try_emplace(2, Task{2, "不应覆盖", false});
    publish(tasks, "处理后的实际任务记录");
    lesson::projectCheck("records", tasks.size() == 1 && !inserted && tasks.at(2).done,
        "保留实际修改后的记录及稳定 ID", {{"保留条目", lesson::number(tasks.size())}});
}
