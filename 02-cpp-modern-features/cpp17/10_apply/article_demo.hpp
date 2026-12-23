#pragma once

// std::apply 将 tuple 里的元素依次展开为函数的实参。
#include <iostream>
#include <string>
#include <tuple>

namespace article {
inline void print(int number, double pi, const std::string& text)
{
    std::cout << "Arguments: " << number << ' ' << pi << ' ' << text << '\n';
}

inline int run()
{
    auto args = std::make_tuple(10, 3.14, std::string("hello"));
    std::apply(print, args); // 相当于调用 print(10, 3.14, "hello")。
    return 0;
}
}
