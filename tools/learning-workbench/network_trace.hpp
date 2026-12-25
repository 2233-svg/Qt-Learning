#pragma once

#include "lesson_trace.hpp"

namespace lesson {
inline void wireEvent(const std::string& protocol, const std::string& left, const std::string& right,
                      const std::string& segment, const std::string& message, std::string_view bytes,
                      std::initializer_list<std::pair<std::string, std::string>> values = {}, bool reverse = false,
                      std::source_location source = std::source_location::current())
{
    const auto fields = ",\"wire\":{\"protocol\":\"" + trace::escapeJson(protocol)
        + "\",\"left\":\"" + trace::escapeJson(left) + "\",\"right\":\"" + trace::escapeJson(right)
        + "\",\"segment\":\"" + trace::escapeJson(segment) + "\",\"length\":" + number(bytes.size())
        + ",\"reverse\":" + (reverse ? "true" : "false")
        + ",\"hex\":\"" + detail::hexBytes(bytes.substr(0, 24)) + "\"}";
    detail::publishValues(message, values, source, false, fields);
}
} // namespace lesson
