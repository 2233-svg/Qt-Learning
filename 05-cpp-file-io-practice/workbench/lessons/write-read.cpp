#include "lesson_trace.hpp"
#include <fstream>

int main()
{
    const int number = 7;
    {
        std::ofstream out("note.txt");
        if (!(out << number << '\n')) return 1;
    }
    lesson::step("文件已写入", {{"路径", "note.txt"}, {"写入值", lesson::number(number)}});
    std::ifstream in("note.txt");
    int read = 0;
    const bool ok = static_cast<bool>(in >> read);
    lesson::step("读回内容", {{"读取成功", lesson::yes(ok)}, {"读回值", lesson::number(read)}});
    return ok && read == number ? 0 : 1;
}
