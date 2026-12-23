#pragma once

// if consteval 区分当前调用是否正在进行常量求值。
#include <iostream>

namespace article {
#if defined(__cpp_if_consteval) && __cpp_if_consteval >= 202106L
consteval int square(int value) { return value * value; }

constexpr int compute(int value)
{
    if consteval {
        return square(value); // 常量求值时调用 consteval 函数。
    } else {
        return value * 2;
    }
}
#endif

inline int run()
{
#if defined(__cpp_if_consteval) && __cpp_if_consteval >= 202106L
    constexpr int compileTime = compute(5); // constexpr 初始化要求常量求值。
    int runtime = compute(5);                // 普通初始化选择运行时分支。
    static_assert(compileTime == 25);
    std::cout << "Constant evaluation: " << compileTime << '\n';
    std::cout << "Ordinary call: " << runtime << '\n';
    return 0;
#else
    std::cout << "SKIP: if consteval is unavailable in this compiler.\n";
    return 77;
#endif
}
}
