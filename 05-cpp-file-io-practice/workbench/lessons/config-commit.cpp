#include "file_trace.hpp"

#include <charconv>
#include <string_view>

int main()
{
    int activePort = 8080;
    std::string_view line = "port=9000";
    const auto equals = line.find('=');
    int candidate = 0;
    bool valid = false;
    if (equals != line.npos && line.substr(0, equals) == "port") {
        const auto value = line.substr(equals + 1);
        const char* end = value.data() + value.size();
        const auto parsed = std::from_chars(value.data(), end, candidate);
        valid = parsed.ec == std::errc{} && parsed.ptr == end
            && candidate >= 1 && candidate <= 65535;
    }
    lesson::fileEvent("verify", "候选配置", "校验候选配置", {{"当前端口", lesson::number(activePort)},
        {"收到的配置", std::string(line)}, {"候选通过校验", lesson::yes(valid)}});

    if (valid)
        activePort = candidate;
    lesson::fileEvent("verify", "当前配置", valid ? "提交新配置" : "保留旧配置", {{"当前端口", lesson::number(activePort)}});
}
