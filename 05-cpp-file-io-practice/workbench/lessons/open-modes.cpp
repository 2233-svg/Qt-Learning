#include "lesson_trace.hpp"

#include <fstream>
#include <iterator>

int main()
{
    const char* path = "modes.txt";
    std::ofstream seed(path, std::ios::binary);
    seed << "ABC";
    seed.close();
    if (!seed)
        return 1;

    // 使用同一个初始文件。app 会在每次写入前移到末尾。
    const auto mode = std::ios::app;
    std::fstream file(path, std::ios::in | std::ios::out | std::ios::binary | mode);
    if (!file)
        return 1;
    lesson::step("打开后", {{"原内容", "ABC"}, {"写指针", lesson::number(file.tellp())}});
    file.seekp(0);
    lesson::step("尝试回到开头", {{"写指针", lesson::number(file.tellp())}});
    file << 'X';
    file.close();
    if (!file)
        return 1;

    std::ifstream readback(path, std::ios::binary);
    if (!readback)
        return 1;
    const std::string content{std::istreambuf_iterator<char>(readback), {}};
    lesson::step("写入后的磁盘内容", {{"写入字符", "X"}, {"实际内容", content}});
}
