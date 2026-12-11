#include "lesson_demos.hpp"
#include "../../../common/console_utf8.hpp"

#include <exception>
#include <iostream>
#include <string>

namespace note_demos {

const Lesson* lessons()
{
    static const Lesson catalog[] = {
        {"day01", "基础类型、流、命名空间与 string", day01},
        {"day02", "函数、引用、指针与栈/堆", day02},
        {"day03", "inline、类与封装", day03},
        {"day04", "构造函数与初始化列表", day04},
        {"day05", "this、拷贝、深拷贝与对象布局", day05},
        {"day06", "析构、RAII、匿名对象与友元", day06},
        {"day07", "运算符重载与 static", day07},
        {"day08", "单例与设计取舍", day08},
        {"day09", "继承、多继承与菱形问题", day09},
        {"day10", "虚函数、多态与虚析构", day10},
        {"day11", "const、异常、类型转换与 explicit", day11},
        {"day12", "模板、序列容器与迭代器", day12},
        {"day13", "map/set、适配器与 C++11 常用语法", day13},
        {"day14", "new 失败处理与智能指针", day14},
        {"day15", "红黑树性质和插入修复", day15},
    };
    return catalog;
}

std::size_t lesson_count()
{
    return 15;
}

} // namespace note_demos

int main(int argc, char** argv)
{
    // 初始化 Windows 控制台 UTF-8 后，根据第一个命令行参数选择要运行的课程。
    console_utf8::configure();
    const auto* catalog = note_demos::lessons();

    if (argc < 2 || std::string(argv[1]) == "list" || std::string(argv[1]) == "--help") {
        // 没有参数或请求帮助时，显示全部课程编号和对应主题。
        std::cout << "C++ 基础笔记 Demo\n用法：cpp_notes_demo <day01..day15 | all | list>\n";
        for (std::size_t i = 0; i < note_demos::lesson_count(); ++i)
            std::cout << "  " << catalog[i].id << "  " << catalog[i].title << '\n';
        return 0;
    }

    try {
        const std::string selection(argv[1]);
        if (selection == "all") {
            // all 按课程表顺序运行全部示例。
            for (std::size_t i = 0; i < note_demos::lesson_count(); ++i) {
                std::cout << "\n[" << catalog[i].id << "] " << catalog[i].title << '\n';
                catalog[i].run(std::cout);
            }
            std::cout << "\n全部 15 节基础 Demo 通过。\n";
            return 0;
        }

        for (std::size_t i = 0; i < note_demos::lesson_count(); ++i) {
            if (selection == catalog[i].id) {
                // 找到对应编号后运行该节，并在所有 require 检查通过时输出 PASS。
                std::cout << '[' << catalog[i].id << "] " << catalog[i].title << '\n';
                catalog[i].run(std::cout);
                std::cout << "PASS\n";
                return 0;
            }
        }

        std::cerr << "未知课程编号；运行 cpp_notes_demo list 查看列表。\n";
        return 2;
    } catch (const std::exception& error) {
        std::cerr << "FAIL: " << error.what() << '\n';
        return 1;
    }
}
