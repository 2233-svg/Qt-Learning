#pragma once

#include "trace_api.hpp"

#include <array>
#include <initializer_list>
#include <string>
#include <utility>

namespace lesson {
// Each call publishes the values that the running code has actually computed.
inline void step(const std::string& description,
                 std::initializer_list<std::pair<std::string, std::string>> values)
{
    std::string json = "{\"kind\":\"values\",\"message\":\""
        + trace::escapeJson(description) + "\",\"rows\":[";
    bool first = true;
    for (const auto& [name, value] : values) {
        if (!first)
            json += ',';
        first = false;
        json += "[\"" + trace::escapeJson(name) + "\",\"" + trace::escapeJson(value) + "\"]";
    }
    trace::writeFrame(json + "]}");
}

inline std::string number(long long value)
{
    return std::to_string(value);
}

inline std::string yes(bool value)
{
    return value ? "是" : "否";
}

inline void plot(const std::string& description, const std::vector<std::pair<double, double>>& points,
                 const std::array<double, 4>& bounds = {})
{
    std::string json = "{\"kind\":\"plot\",\"message\":\"" + trace::escapeJson(description)
                       + "\",\"points\":[";
    bool first = true;
    for (const auto& [x, y] : points) {
        if (!first)
            json += ',';
        first = false;
        json += '[' + std::to_string(x) + ',' + std::to_string(y) + ']';
    }
    json += ']';
    if (bounds[0] < bounds[1] && bounds[2] < bounds[3]) {
        json += ",\"bounds\":[" + std::to_string(bounds[0]) + ',' + std::to_string(bounds[1])
            + ',' + std::to_string(bounds[2]) + ',' + std::to_string(bounds[3]) + ']';
    }
    trace::writeFrame(json + '}');
}
} // namespace lesson
