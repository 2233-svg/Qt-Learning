#include "file_trace.hpp"

#include <filesystem>
#include <fstream>
#include <string_view>

int main()
{
    const std::size_t limit = 8;
    const char* active = "active.log";
    const char* previous = "active.1.log";
    std::size_t current = 0;
    for (std::string_view line : {"甲\n", "乙\n", "丙\n"}) {
        if (line.size() > limit) {
            lesson::step("单条记录超过上限", {{"记录字节数", lesson::number(line.size())}});
            continue;
        }
        if (current + line.size() > limit) {
            std::error_code error;
            std::filesystem::rename(active, previous, error);
            if (error) {
                lesson::check(false, "日志轮转失败", {{"错误码", lesson::number(error.value())}});
                return 1;
            }
            lesson::fileEvent("rename", active, "旧日志移到历史文件",
                              {{"历史文件", previous}, {"保留字节", lesson::number(current)}}, {}, false, previous);
            current = 0;
        }
        std::ofstream out(active, std::ios::app | std::ios::binary);
        out << line;
        out.close();
        if (!out)
            return 1;
        current += line.size();
        lesson::fileEvent("write", active, "成条追加", {{"本条 UTF-8 字节", lesson::number(line.size())},
            {"当前活跃文件字节", lesson::number(current)}},
            {static_cast<long long>(current - line.size()), static_cast<long long>(line.size()),
             static_cast<long long>(line.size()), static_cast<long long>(current), line});
    }
}
