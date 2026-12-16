#include "lesson_demos.hpp"
#include "../../../common/console_utf8.hpp"

#include <iostream>
#include <string_view>

// 这个文件只负责选课；学习时直接打开对应 dayXX 文件即可。
struct Lesson {
    std::string_view id;
    std::string_view title;
    void (*run)();
};

const Lesson lessons[] = {
    {"day01", "类型、字符串、结构体和输入输出", day01},
    {"day02", "函数、默认参数、重载、引用和指针", day02},
    {"day03", "类、封装和 inline", day03},
    {"day04", "构造函数和初始化列表", day04},
    {"day05", "this、深浅拷贝和对象大小", day05},
    {"day06", "析构、生命周期和友元", day06},
    {"day07", "运算符重载和 static", day07},
    {"day08", "单例", day08},
    {"day09", "继承和菱形问题", day09},
    {"day10", "虚函数、多态和虚析构", day10},
    {"day11", "const、转换、explicit 和异常", day11},
    {"day12", "模板、序列容器和迭代器", day12},
    {"day13", "关联容器、适配器和算法", day13},
    {"day14", "new 和智能指针", day14},
    {"day15", "红黑树：右旋和变色", day15},
};

int main(int argc, char** argv)
{
    console_utf8::configure();
    std::string_view choice = argc > 1 ? argv[1] : "list";
    if (choice == "list" || choice == "--help") {
        std::cout << "用法：cpp_notes_demo <day01..day15 | all | list>\n";
        for (const Lesson& lesson : lessons)
            std::cout << lesson.id << "  " << lesson.title << '\n';
        return 0;
    }

    for (const Lesson& lesson : lessons) {
        if (choice == "all" || choice == lesson.id) {
            std::cout << "\n[" << lesson.id << "] " << lesson.title << '\n';
            lesson.run();
            if (choice != "all")
                return 0;
        }
    }
    if (choice == "all")
        return 0;

    std::cerr << "未知课程编号，请运行 cpp_notes_demo list。\n";
    return 2;
}
