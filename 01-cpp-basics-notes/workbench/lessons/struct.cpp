#include "lesson_trace.hpp"

int main()
{
    struct Student { std::string name; int age; };
    Student student{"小明", 18};
    lesson::step("初始化学生", {{"name", student.name}, {"age", lesson::number(student.age)}});
    ++student.age;
    lesson::step("为年龄加一", {{"name", student.name}, {"age", lesson::number(student.age)}});
}
