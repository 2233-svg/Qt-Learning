#include <iostream>
#include <ranges>
#include <vector>

struct Task {
    int minutes;
    bool completed;
};

int main()
{
    std::vector<Task> tasks{{30, false}, {25, false}, {15, true}};
    auto upcoming = std::views::filter(tasks, [](const Task& task) { return !task.completed; });
    for (auto& task : upcoming)
        task.minutes += 5;
    for (const auto& task : tasks)
        std::cout << (task.completed ? "completed " : "pending ") << task.minutes << " min\n";
}
