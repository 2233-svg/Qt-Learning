#include "file_trace.hpp"
#include "practice_paths.h"

#include <filesystem>
#include <fstream>
#include <iterator>

int main()
{
    const auto seed = std::filesystem::u8path(IO_PRACTICE_DATA_DIR_UTF8) / "sync_seed";
    const char* file = "same_size.txt";
    std::ifstream source(seed / "source" / file, std::ios::binary);
    if (!source)
        return 1;
    std::ifstream target(seed / "target" / file, std::ios::binary);
    if (!target) {
        if (std::filesystem::exists(seed / "target" / file))
            return 1;
        lesson::fileEvent("verify", std::string("source/") + file, "预览：目标缺少文件",
                          {{"文件", file}, {"计划动作", "新增"}}, {}, false, std::string("target/") + file);
        return 0;
    }
    const std::string sourceBytes{std::istreambuf_iterator<char>(source), {}};
    const std::string targetBytes{std::istreambuf_iterator<char>(target), {}};
    lesson::fileEvent("verify", std::string("source/") + file, "大小相同也要比较内容", {{"文件", file},
        {"字节数相同", lesson::yes(sourceBytes.size() == targetBytes.size())},
        {"内容相同", lesson::yes(sourceBytes == targetBytes)},
        {"计划动作", sourceBytes == targetBytes ? "跳过" : "更新"}}, {}, false, std::string("target/") + file);
}
