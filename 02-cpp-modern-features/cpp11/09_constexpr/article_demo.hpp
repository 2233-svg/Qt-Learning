#pragma once

// 用常量实参调用 constexpr 函数，可以把结果用在需要常量表达式的地方。
#include <array>
#include <iostream>

namespace article {
constexpr int factorial(int n)
{
    // C++11 的 constexpr 函数可用单条 return 和递归表达计算。
    return n <= 1 ? 1 : n * factorial(n - 1);
}

inline int run()
{
    constexpr int size = factorial(5);
    static_assert(size == 120, "5! is 120");
    const std::array<int, size> values{}; // 模板参数要求编译期常量。
    std::cout << "5 factorial: " << values.size() << '\n';
    return 0;
}
}
