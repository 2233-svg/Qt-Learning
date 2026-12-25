#pragma once

#include "lesson_trace.hpp"

#include <span>

namespace lesson {
struct TaskState {
    int id;
    std::string title;
    bool done = false;
};

inline void taskBoard(std::span<const TaskState> tasks, const std::string& message,
                      std::initializer_list<std::pair<std::string, std::string>> values = {}, int active = -1,
                      std::source_location source = std::source_location::current())
{
    std::string fields = ",\"tasks\":[";
    for (const auto& task : tasks) {
        if (fields.back() != '[')
            fields += ',';
        fields += "{\"id\":" + number(task.id) + ",\"title\":\"" + trace::escapeJson(task.title)
            + "\",\"done\":" + (task.done ? "true" : "false") + '}';
    }
    fields += "],\"activeTask\":" + number(active);
    detail::publishValues(message, values, source, false, fields);
}
} // namespace lesson
