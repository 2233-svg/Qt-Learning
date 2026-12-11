#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <iomanip>
#include <limits>
#include <sstream>
#include <string>

// 本节路线：bool -> string/struct -> 输入流解析文本 -> string 与 C 字符串接口。
// 建议从上往下读；每段 require 是自动检查，检查失败会报告错误。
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

    // 1. bool 表示 true/false。流默认把它输出为 1/0；boolalpha 临时改为单词。
    // noboolalpha 恢复流的默认格式，避免格式设置意外影响后续输出。
    const bool ready = true;
    out << "bool 默认输出数字：" << ready << "；boolalpha 输出文字："
        << std::boolalpha << ready << std::noboolalpha << '\n';
    // require(condition, message) 是本项目提供的运行时检查：条件为 false 就抛异常。
    // 它不是 std::require，也不是 C++20 的 requires；它能让每节示例自动检查结果。
    require(ready && sizeof(bool) >= 1, "bool 的值或大小检查失败");

    // 2. std::string 管理可变长度文本，不需要手工维护字符数组和末尾 '\0'。
    // '+' 拼接字符串；at(0) 带边界检查，越界会抛异常，适合需要安全访问时使用。
    const std::string first = "C++";
    const std::string message = first + " " + std::string("入门");
    require(message == "C++ 入门", "string 拼接结果错误");
    require(message.at(0) == 'C', "string::at 读取错误");

    // 3. struct 把相关数据组织成一个类型；聚合初始化按成员声明顺序赋值。
    // lesson01:: / lesson01::words:: 是限定名，明确名字所属范围，减少同名冲突。
    lesson01::Student student{"小林", 95};
    require(student.score == 95, "struct 初始化错误");
    out << lesson01::words::greeting(student.name) << "，string=" << message << '\n';

    // 4. istringstream 把已有文本当输入源，适合解析字符串和编写可重复的输入示例。
    // >> 按空白分隔并转换类型；读完数字后，行尾换行符仍留在输入流里。
    std::istringstream input("18 3.5\n小林 同学\n");
    int age = 0;
    double average = 0.0;
    std::string name;
    input >> age >> average;

    // ignore(count, delimiter) 最多丢弃 count 个字符，遇到 delimiter 也会停止并丢掉它。
    // numeric_limits<streamsize>::max() 避免随手写 1000 造成行长超过限制时残留字符。
    // 清掉数字行尾后，getline 才会从下一行开始，而不是立即读到空行。
    input.ignore(std::numeric_limits<std::streamsize>::max(), '\n');

    // getline 读到换行符为止；中间空格会保留，换行符被取走但不会存入 name。
    std::getline(input, name);
    require(age == 18 && average == 3.5 && name == "小林 同学", "流式输入或 getline 错误");
    out << "读取结果：年龄=" << age << "，平均分=" << average
        << "，姓名（保留空格）=" << name << '\n';

    // 5. c_str() 返回 string 内部以 '\0' 结尾的 const char*，可传给只接收 C 字符串的接口。
    // 这是借用指针：内存仍由 message 管理；不能 delete，也不能在 message 修改/销毁后继续使用。
    const char* borrowed = message.c_str();
    require(std::string(borrowed) == message, "c_str() 返回内容与原字符串不一致");
    out << "c_str() 内容：" << borrowed << '\n';

    // TODO：改输入为“21 4.2\n王小明 同学\n”，读出年龄、分数和完整姓名。
    // TODO：用 ostringstream 拼出“姓名: 分数”，再取出生成的 string。
    // TODO：尝试访问 message.at(message.size())，观察越界时的行为并说明原因。
}

} // namespace note_demos
