#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <sstream>
#include <string>

int main()
{
    std::istringstream input("18\nAda Lovelace\n");
    int age = 0;
    std::string name;
    input >> age;
    input.ignore(); // 这里已知一个换行紧跟在整数后面。
    std::getline(input, name);
    lesson::step("读取记录", {{"age", lesson::number(age)}, {"name", "[" + name + "]"}});
}
