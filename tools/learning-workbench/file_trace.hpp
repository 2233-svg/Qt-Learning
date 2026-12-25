#pragma once

#include "lesson_trace.hpp"

#include <string_view>

namespace lesson {
struct FileRange {
    long long offset = -1;
    long long requested = -1;
    long long actual = -1;
    long long size = -1;
    std::string_view data;
};

inline void fileEvent(const std::string& operation, const std::string& path,
                      const std::string& description,
                      std::initializer_list<std::pair<std::string, std::string>> values = {},
                      FileRange range = {}, bool failed = false, const std::string& destination = {},
                      std::source_location source = std::source_location::current())
{
    const auto bytes = detail::hexBytes(range.data.substr(0, 48), "");
    const auto fields = ",\"file\":{\"operation\":\"" + trace::escapeJson(operation)
        + "\",\"path\":\"" + trace::escapeJson(path) + "\",\"destination\":\"" + trace::escapeJson(destination)
        + "\",\"offset\":" + number(range.offset) + ",\"requested\":" + number(range.requested)
        + ",\"actual\":" + number(range.actual) + ",\"size\":" + number(range.size)
        + ",\"hex\":\"" + bytes + "\"}";
    detail::publishValues(description, values, source, failed, fields);
}
} // namespace lesson
