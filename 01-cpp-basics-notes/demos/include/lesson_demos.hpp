#pragma once

#include <cstddef>
#include <iosfwd>
#include <string_view>

namespace note_demos {

// 各节接收 std::ostream&：借用调用者提供的输出流，不拥有也不关闭它。
// 传 std::cout 会输出到控制台；传 stringstream 则可捕获输出用于测试。
using LessonFunction = void (*)(std::ostream&);

struct Lesson {
    std::string_view id;
    std::string_view title;
    LessonFunction run;
};

const Lesson* lessons();
std::size_t lesson_count();

void day01(std::ostream& out);
void day02(std::ostream& out);
void day03(std::ostream& out);
void day04(std::ostream& out);
void day05(std::ostream& out);
void day06(std::ostream& out);
void day07(std::ostream& out);
void day08(std::ostream& out);
void day09(std::ostream& out);
void day10(std::ostream& out);
void day11(std::ostream& out);
void day12(std::ostream& out);
void day13(std::ostream& out);
void day14(std::ostream& out);
void day15(std::ostream& out);

} // namespace note_demos
