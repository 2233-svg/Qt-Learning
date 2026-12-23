#pragma once

// 编译器按 T 选择分支，丢弃当前实例不适用的分支。
#include <iostream>
#include <type_traits>

namespace article {
template<class T>
void print(T value)
{
    if constexpr (std::is_integral_v<T>) {
        std::cout << "Integer: " << value << '\n';
    } else if constexpr (std::is_floating_point_v<T>) {
        std::cout << "Floating point: " << value << '\n';
    } else {
        std::cout << "Other: " << value << '\n';
    }
}

inline int run()
{
    print(10);
    print(3.14);
    print("hello");
    return 0;
}
}
