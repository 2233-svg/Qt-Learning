#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <iomanip>
#include <sstream>
#include <string>

namespace note_demos {

namespace lesson01 {
struct Student {
    std::string name;
    int score;
};

namespace words {
std::string greeting(const std::string& name)
{
    return "你好，" + name;
}
} // namespace words
} // namespace lesson01

void day01(std::ostream& out)
{
    heading(out, "bool、string、struct、命名空间和输入流");

    const bool ready = true;
    out << "bool 默认输出数字：" << ready << "；boolalpha 输出文字："
        << std::boolalpha << ready << std::noboolalpha << '\n';
    require(ready && sizeof(bool) >= 1, "bool 的值或大小检查失败");

    const std::string first = "C++";
    const std::string message = first + " " + std::string("入门");
    require(message == "C++ 入门", "string 拼接结果错误");
    require(message.at(0) == 'C', "string::at 读取错误");
    lesson01::Student student{"小林", 95};
    require(student.score == 95, "struct 初始化错误");
    out << lesson01::words::greeting(student.name) << "，string=" << message << '\n';

    std::istringstream input("18 3.5\n小林 同学\n");
    int age = 0;
    double average = 0.0;
    std::string name;
    input >> age >> average;
    input.ignore(1000, '\n');
    std::getline(input, name);
    require(age == 18 && average == 3.5 && name == "小林 同学", "流式输入或 getline 错误");
    out << "读取一行含空格的名字：" << name << "；平均分=" << average << '\n';

    const char* borrowed = message.c_str();
    require(std::string(borrowed) == message, "c_str 转换错误");
    out << "c_str() 暴露以 NUL 结尾的只读字符序列。\n";
}

} // namespace note_demos
