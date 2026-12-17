#pragma once

#include <string>
#include <vector>

struct StudyTask {
    int id;                 // 用来按编号查找任务。
    std::string title;      // 列表里显示的任务名称。
    std::string topic;      // 任务所属的 C++ 主题。
    int minutes;            // 完成任务预计需要的分钟数。
    int priority;           // 优先级数字越小，越先处理。
    bool completed;         // true 表示已完成，false 表示待办。
};

struct Planner {
    std::vector<StudyTask> tasks; // 学习计划中的全部任务。
};

inline Planner samplePlanner()
{
    // 每次运行练习都从这三条示例数据开始。
    return {{
        {1, "Read STL notes", "C++20", 30, 2, false},
        {2, "Finish Lambda kata", "C++11", 25, 1, false},
        {3, "Review smart pointers", "C++11", 15, 3, true},
    }};
}
