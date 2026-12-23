#pragma once

// concept 给模板约束起名字。requires 表达式检查操作能否编译。
#include <concepts>
#include <iostream>

namespace article {
template<class T>
concept Numeric = std::integral<T> || std::floating_point<T>;

template<class T>
concept Addable = requires(T a, T b) {
    a + b; // 检查表达式有效性，这里不会真的求和。
};

template<Numeric T>
T add(T a, T b) { return a + b; }

template<Addable T>
auto doubleValue(T value) { return value + value; }

inline int run()
{
    std::cout << "Integer sum: " << add(2, 3) << '\n';
    std::cout << "Floating sum: " << add(1.5, 2.0) << '\n';
    std::cout << "Double value: " << doubleValue(4) << '\n';
    // add("a", "b"); // C 风格字符串不满足 Numeric，取消注释会编译失败。
    return 0;
}
}
