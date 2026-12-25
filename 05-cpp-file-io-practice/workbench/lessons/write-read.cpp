#include "lesson_trace.hpp"
#include <fstream>

int main()
{
    const int number = 7;
    const char* path = "note.txt";
    std::ofstream out(path);
    lesson::check(out.is_open(), "打开输出文件", {{"路径", path}, {"已打开", lesson::yes(out.is_open())}});
    if (!out)
        return 1;
    out << number << '\n';
    out.close(); // 关闭后检查状态，再打开读端。
    lesson::check(bool(out), "检查写入与关闭", {{"路径", path}, {"写入成功", lesson::yes(bool(out))}});
    if (!out)
        return 1;
    lesson::step("文件已写入", {{"路径", "note.txt"}, {"写入值", lesson::number(number)}});
    std::ifstream in(path);
    int read = 0;
    const bool ok = static_cast<bool>(in >> read);
    lesson::step("读回内容", {{"读取成功", lesson::yes(ok)}, {"读回值", lesson::number(read)}});
    return ok && read == number ? 0 : 1;
}
