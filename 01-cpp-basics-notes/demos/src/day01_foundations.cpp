#include <iostream>
#include <sstream>
#include <string>

namespace school {
int score = 90;
}

struct Student {
    std::string name;
    int age;
};

void day01()
{
    // 1. bool：默认输出 1/0，boolalpha 输出 true/false。
    bool passed = true;
    std::cout << passed << ' ' << std::boolalpha << passed
              << std::noboolalpha << '\n'; // 1 true

    // 2. string：拼接、长度、下标、C 字符串。
    std::string text = "C++";
    text += "!";
    std::cout << text << ' ' << text.size() << ' ' << text[0] << '\n'; // C++! 4 C
    std::cout << text.c_str() << '\n'; // C++!（借用内部字符，不要 delete）
    // TODO：把 text 改成 "Hello"，在运行前预测上面两行输出。

    // 3. struct 把数据放在一起；:: 指定名字属于哪个命名空间。
    Student student{"Xiao Ming", 18};
    std::cout << student.name << ' ' << student.age << '\n'; // Xiao Ming 18
    std::cout << school::score << '\n'; // 90

    // 4. >> 按空白分隔；getline 保留一行中间的空格。
    // 用固定文本代替键盘输入，不用等待；换成 std::cin 就能手动输入。
    std::istringstream input("18\nXiao Ming\n");
    int age;
    std::string name;
    input >> age;
    input.ignore(); // 此处已知数字后紧接一个换行，先取走它。
    std::getline(input, name);
    std::cout << age << ' ' << name << '\n'; // 18 Xiao Ming
    // TODO：注释掉 ignore()，观察 name 为什么变成空字符串，再恢复。
}

// 单独运行本文件的入口；合并运行时由 src/main.cpp 调用 day01()。
#ifndef CPP_NOTES_COMBINED
int main() { day01(); }
#endif
