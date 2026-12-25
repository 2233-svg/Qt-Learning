#include "file_trace.hpp"
#include <fstream>

int main()
{
    const int number = 7;
    const char* path = "note.txt";
    std::ofstream out(path);
    lesson::fileEvent("open", path, "打开输出文件", {{"路径", path}, {"已打开", lesson::yes(out.is_open())}}, {}, !out);
    if (!out)
        return 1;
    out << number << '\n';
    lesson::fileEvent("write", path, "把格式化文本交给输出流", {{"写入值", lesson::number(number)}});
    out.close(); // 关闭后检查状态，再打开读端。
    lesson::fileEvent("close", path, "检查写入与关闭", {{"路径", path}, {"写入成功", lesson::yes(bool(out))}}, {}, !out);
    if (!out)
        return 1;
    std::ifstream in(path);
    lesson::fileEvent("open", path, "重新打开读端", {{"已打开", lesson::yes(in.is_open())}}, {}, !in);
    int read = 0;
    const bool ok = static_cast<bool>(in >> read);
    lesson::fileEvent("read", path, "读回内容", {{"读取成功", lesson::yes(ok)}, {"读回值", lesson::number(read)}}, {}, !ok);
    return ok && read == number ? 0 : 1;
}
