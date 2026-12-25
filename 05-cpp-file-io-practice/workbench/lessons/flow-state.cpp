#include "lesson_trace.hpp"
#include <sstream>

int main()
{
    std::istringstream input("2 5 x");
    int value = 0;
    int count = 0;
    while (input >> value) {
        ++count;
        lesson::step("成功提取一个整数", {{"成功次数", lesson::number(count)},
            {"读到的值", lesson::number(value)}, {"eofbit", lesson::yes(input.eof())}});
    }
    lesson::step(input.eof() ? "读取结束：到达末尾" : "读取结束：剩余字符无法转成整数",
        {{"成功次数", lesson::number(count)}, {"eofbit", lesson::yes(input.eof())},
         {"failbit", lesson::yes(input.fail())}});
}
