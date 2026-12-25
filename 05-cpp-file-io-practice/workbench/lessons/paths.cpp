#include "file_trace.hpp"
#include "practice_paths.h"

#include <filesystem>
#include <fstream>

namespace fs = std::filesystem;

std::string display(const fs::path& path)
{
    const auto utf8 = path.generic_u8string();
    return {utf8.begin(), utf8.end()};
}

int main()
{
    const auto root = fs::u8path(IO_PRACTICE_DATA_DIR_UTF8);
    const auto relative = fs::path("tree") / fs::u8path(u8"中文 空格/报告.txt");
    const auto complete = root / relative;
    lesson::step("把相对路径接到素材根目录", {{"相对路径", display(relative)},
        {"文件名", display(complete.filename())}, {"扩展名", display(complete.extension())}});
    const bool useDataRoot = true;
    const auto candidate = useDataRoot ? complete : relative;
    std::ifstream input(candidate);
    lesson::fileEvent("open", display(candidate), "尝试打开", {{"传入路径", display(candidate)},
        {"已打开", lesson::yes(input.is_open())}});
}
