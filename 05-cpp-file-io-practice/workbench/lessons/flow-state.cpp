#include "file_trace.hpp"
#include <sstream>

int main()
{
    std::istringstream input("2 5 x");
    const bool recover = false;
    int value = 0;
    int count = 0;
    for (;;) {
        if (input >> value) {
            ++count;
            lesson::fileEvent("read", "整数输入流", "读到整数", {{"成功次数", lesson::number(count)},
                {"读到的值", lesson::number(value)}, {"eofbit", lesson::yes(input.eof())}});
            continue;
        }
        lesson::fileEvent("read", "整数输入流", "整数提取停止", {{"eofbit", lesson::yes(input.eof())},
            {"failbit", lesson::yes(input.fail())}, {"badbit", lesson::yes(input.bad())}});
        if (!recover || input.eof() || input.bad())
            break;
        // clear 只清状态。还要消费坏 token，下一轮才能前进。
        input.clear();
        std::string rejected;
        if (!(input >> rejected))
            break;
        lesson::fileEvent("read", "整数输入流", "跳过非法 token", {{"坏数据", rejected}});
    }
}
