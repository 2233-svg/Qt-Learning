#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <iomanip>
#include <limits>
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
    heading(out, "基础类型、字符串、结构体、命名空间和输入流");

    // 1. bool：默认按 0/1 输出；std::boolalpha 会改成 true/false。
    const bool ready = true;
    out << "bool 默认输出数字：" << ready << "；boolalpha 输出文字："
        << std::boolalpha << ready << std::noboolalpha << '\n';
    // require 是本项目的运行时检查：条件为 false 时会抛出异常并报告失败。
    require(ready && sizeof(bool) >= 1, "bool 的值或大小检查失败");

    // 2. std::string：可以拼接字符串，也可以用 at() 带边界检查地访问字符。
    const std::string first = "C++";
    const std::string message = first + " " + std::string("入门");
    require(message == "C++ 入门", "string 拼接结果错误");
    require(message.at(0) == 'C', "string::at 读取错误");

    // 3. struct 和命名空间：聚合初始化给成员赋值；限定名表明类型/函数属于哪个命名空间。
    lesson01::Student student{"小林", 95};
    require(student.score == 95, "struct 初始化错误");
    out << lesson01::words::greeting(student.name) << "，string=" << message << '\n';

    // 4. std::istringstream：把这段文本当作输入源，演示效果类似从 std::cin 读取。
    // 前两个值由 >> 按空白分隔读取；读取完 average 后，行尾换行符仍留在流里。
    std::istringstream input("18 3.5\n小林 同学\n");
    int age = 0;
    double average = 0.0;
    std::string name;
    input >> age >> average;

    // 丢弃本行剩余内容（包括换行符），这样 getline 才会读到下一行，而不是读到空行。
    input.ignore(std::numeric_limits<std::streamsize>::max(), '\n');

    // getline 读到换行符为止；保存整行文本且保留中间的空格，不把换行符放进 name。
    std::getline(input, name);
    require(age == 18 && average == 3.5 && name == "小林 同学", "流式输入或 getline 错误");
    out << "读取结果：年龄=" << age << "，平均分=" << average
        << "，姓名（保留空格）=" << name << '\n';

    // 5. c_str()：提供指向 string 内部、以 '\0' 结尾的只读字符序列。
    // 这种指针常用于只接受 const char* 的旧式 C 接口；它借用 message 的内存，不能单独释放。
    const char* borrowed = message.c_str();
    require(std::string(borrowed) == message, "c_str() 返回内容与原字符串不一致");
    out << "c_str() 内容：" << borrowed << '\n';
}

} // namespace note_demos
