#include "lesson_trace.hpp"
#include <sstream>

int main()
{
    std::istringstream input("2 5 x");
    int value = 0;
    while (input >> value)
        lesson::step("读取整数", {{"value", lesson::number(value)}});
    lesson::step("停止条件", {{"eof", lesson::yes(input.eof())}, {"fail", lesson::yes(input.fail())}});
}
