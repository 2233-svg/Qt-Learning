#include <iostream>

namespace {
// inline 不保证机器码内联；短函数的定义可以放在头文件中供多个源文件包含。
inline int square(int n) { return n * n; }

class Student {
private:
    int score = 0; // 外部不能直接访问。

public:
    void set_score(int value); // 声明：告诉编译器有这个函数。
    int get_score() const { return score; } // 类内定义的函数隐式 inline。
};

// 类外定义；分文件时，类声明放 .hpp，这段定义放 .cpp。
void Student::set_score(int value)
{
    if (value >= 0 && value <= 100)
        score = value;
}
}

void day03()
{
    Student student;
    student.set_score(90);
    std::cout << student.get_score() << '\n'; // 90
    student.set_score(-1);
    std::cout << student.get_score() << '\n'; // 90，非法值未写入。
    std::cout << square(3) << '\n'; // 9

    // student.score = -1; // 编译错误：score 是 private。
    // TODO：增加 pass() const，分数 >= 60 时返回 true，并打印结果。
    // TODO：增加另一个 Student，设置不同分数，观察每个对象各有自己的 score。
    // TODO：把 Student 的声明和定义分别移到 student.hpp / student.cpp。
}

#ifndef CPP_NOTES_COMBINED
int main() { day03(); }
#endif
