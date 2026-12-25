#include "file_trace.hpp"
#include "practice_paths.h"

#include <filesystem>
#include <fstream>

int main()
{
    const auto root = std::filesystem::u8path(IO_PRACTICE_DATA_DIR_UTF8);
    const char* sample = "lines_utf8.txt";
    std::ifstream input(root / "text" / sample, std::ios::binary);
    if (!input) {
        lesson::check(false, "无法打开输入文件", {{"文件", sample}});
        return 1;
    }

    int lines = 0;
    int empty = 0;
    long long offset = 0;
    std::string line;
    while (std::getline(input, line)) {
        ++lines;
        empty += line.empty();
        // 加方括号，方便看出空行和首尾空格。
        const auto size = static_cast<long long>(line.size());
        lesson::fileEvent("read", sample, "成功读到一行", {{"行号", lesson::number(lines)},
                          {"内容", "[" + line + "]"}, {"字节数", lesson::number(size)}}, {offset, -1, size, -1, line});
        offset += size + (input.eof() ? 0 : 1);
    }
    lesson::check(input.eof() && !input.bad(), "统计完成",
        {{"总行数", lesson::number(lines)}, {"空行数", lesson::number(empty)}});
    return input.eof() && !input.bad() ? 0 : 1;
}
