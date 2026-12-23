#pragma once

// C++14 允许 constexpr 函数包含局部变量和循环。
#include <iostream>

namespace article {
constexpr int factorial(int n)
{
    int result = 1;
    for (int i = 2; i <= n; ++i) {
        result *= i;
    }
    return result;
}

inline int run()
{
    constexpr int result = factorial(5);
    static_assert(result == 120, "5! is 120");
    std::cout << "5 factorial: " << result << '\n';
    return 0;
}
}
