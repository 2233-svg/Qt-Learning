#pragma once

#include "trace_api.hpp"

#include <array>
#include <initializer_list>
#include <source_location>
#include <string>
#include <string_view>
#include <utility>

namespace lesson {
namespace detail {
inline void publishValues(const std::string& description,
                          std::initializer_list<std::pair<std::string, std::string>> values,
                          std::source_location source, bool failed, const std::string& fields = {})
{
    std::string json = "{\"kind\":\"values\",\"message\":\""
        + trace::escapeJson(description) + "\",\"line\":"
        + std::to_string(source.line()) + ",\"failed\":" + (failed ? "true" : "false") + ",\"rows\":[";
    bool first = true;
    for (const auto& [name, value] : values) {
        if (!first)
            json += ',';
        first = false;
        json += "[\"" + trace::escapeJson(name) + "\",\"" + trace::escapeJson(value) + "\"]";
    }
    trace::writeFrame(json + ']' + fields + '}');
}

inline std::string hexBytes(std::string_view data, const char* separator = " ")
{
    std::string bytes;
    constexpr char digits[] = "0123456789ABCDEF";
    for (const unsigned char byte : data) {
        if (!bytes.empty())
            bytes += separator;
        bytes += digits[byte >> 4];
        bytes += digits[byte & 15];
    }
    return bytes;
}
} // namespace detail

// Each call publishes the values that the running code has actually computed.
inline void step(const std::string& description,
                 std::initializer_list<std::pair<std::string, std::string>> values,
                 std::source_location source = std::source_location::current(),
                 bool failed = false)
{
    detail::publishValues(description, values, source, failed);
}

inline void check(bool passed, const std::string& description,
                  std::initializer_list<std::pair<std::string, std::string>> values,
                  std::source_location source = std::source_location::current())
{
    step(description, values, source, !passed);
}

inline void projectCheck(std::string_view id, bool passed, const std::string& description,
                         std::initializer_list<std::pair<std::string, std::string>> values,
                         std::source_location source = std::source_location::current())
{
    detail::publishValues(description, values, source, !passed,
                          ",\"checkpoint\":\"" + trace::escapeJson(std::string(id)) + "\"");
}

inline std::string number(long long value)
{
    return std::to_string(value);
}

inline std::string yes(bool value)
{
    return value ? "是" : "否";
}

// Each row lists the nodes reached by arrows from that row's node.
inline void diagram(const std::string& description, const std::vector<std::string>& labels,
                    const std::vector<std::vector<trace::Edge>>& arrows,
                    int activeNode, const std::vector<bool>& complete = {},
                    std::source_location source = std::source_location::current())
{
    trace::graph(arrows, activeNode, complete, {}, {}, description, {}, true, {}, false, {}, labels, source);
}

inline void plot(const std::string& description, const std::vector<std::pair<double, double>>& points,
                 const std::array<double, 4>& bounds = {},
                 std::source_location source = std::source_location::current())
{
    std::string json = "{\"kind\":\"plot\",\"message\":\"" + trace::escapeJson(description)
                       + "\",\"line\":" + std::to_string(source.line()) + ",\"points\":[";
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
