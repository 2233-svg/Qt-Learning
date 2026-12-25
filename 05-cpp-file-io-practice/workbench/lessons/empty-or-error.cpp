#include "file_trace.hpp"

#include <fstream>
#include <optional>

// 显式区分「文件为空」和「未打开文件」。
std::optional<std::string> readFirstLine(const char* path)
{
    std::ifstream file(path);
    if (!file)
        return std::nullopt;
    std::string line;
    if (std::getline(file, line) || (file.eof() && !file.bad()))
        return line;
    return std::nullopt;
}

int main()
{
    std::ofstream seed("empty.txt");
    // 试试在这里用 seed << "hello\n" 写入一行。
    seed.close();
    if (!seed)
        return 1;
    for (const auto* path : {"empty.txt", "missing.txt"}) {
        const auto first = readFirstLine(path); // 函数返回时，局部文件流已经析构。
        lesson::fileEvent("read", path, first ? "读到了有效结果" : "文件读取失败",
            {{"文件", path}, {"结果", first ? "[" + *first + "]" : "无结果"}});
    }
}
