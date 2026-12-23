#pragma once

// 把成员初始化集中到参数最全的构造函数。
#include <iostream>
#include <string>

namespace article {
struct Person {
    std::string name;
    int age;
    std::string city;

    Person(const std::string& n, int a, const std::string& c)
        : name(n), age(a), city(c) {}
    Person(const std::string& n, int a) : Person(n, a, "Beijing") {}
    Person() : Person("Unknown", 0) {} // 通过两参数版本继续委托。
};

inline int run()
{
    const Person guest;
    const Person student("Alice", 18);
    std::cout << "Default: " << guest.name << ", " << guest.age << ", " << guest.city << '\n';
    std::cout << "Custom: " << student.name << ", " << student.age << ", " << student.city << '\n';
    return 0;
}
}
