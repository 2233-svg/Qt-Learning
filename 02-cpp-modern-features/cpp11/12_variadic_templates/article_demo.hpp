#pragma once

// 每次取出参数包的第一个值，把其余参数继续交给下一次调用。
#include <iostream>
#include <tuple>

namespace article {
template<class T>
void print(T last)
{
    std::cout << last << '\n'; // 只剩一个参数时结束递归。
}

template<class T, class... Rest>
void print(T first, Rest... rest)
{
    std::cout << first << ' ';
    print(rest...); // ... 展开参数包，将值分别传入。
}

inline int run()
{
    std::cout << "Arguments: ";
    print(1, "hello", 3.14, 'c');
    const auto values = std::make_tuple(1, "hello", 3.14, 'c');
    std::cout << "Tuple size: " << std::tuple_size<decltype(values)>::value << '\n';
    return 0;
}
}
