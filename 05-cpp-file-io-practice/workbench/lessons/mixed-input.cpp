#include "file_trace.hpp"

#include <sstream>

int main()
{
    std::istringstream input("1001 92 Ada Lovelace\n");
    int id = 0;
    int score = 0;
    if (!(input >> id >> score))
        return 1;
    lesson::fileEvent("read", "内存字符流", "读取学号和分数", {{"学号", lesson::number(id)}, {"分数", lesson::number(score)},
        {"缓冲区下一个字符", input.peek() == ' ' ? "空格" : "其他"}});

    // 记录约定用一个空格分隔分数和姓名。
    const bool consumeSeparator = false;
    if (consumeSeparator && input.peek() == ' ')
        input.get();

    std::string name;
    if (!std::getline(input, name))
        return 1;
    lesson::fileEvent("read", "内存字符流", "从当前位置读到行尾",
                      {{"姓名", "[" + name + "]"}, {"字节数", lesson::number(name.size())}},
                      {-1, -1, static_cast<long long>(name.size()), -1, name});
}
