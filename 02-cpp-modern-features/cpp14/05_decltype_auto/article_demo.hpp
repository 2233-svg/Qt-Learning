#pragma once

// decltype(auto) 按 decltype 的规则推导，可以保留引用和 const。
#include <iostream>
#include <type_traits>

namespace article {
inline int run()
{
    int value = 10;
    int& reference = value;
    auto copy = reference;              // int，复制当前值。
    decltype(auto) alias = reference;   // int&，仍指向 value。
    const int fixed = 30;
    decltype(auto) fixedCopy = fixed;   // const int，保留顶层 const。
    static_assert(std::is_same<decltype(fixedCopy), const int>::value, "const is kept");

    alias = 20;
    std::cout << "Copy: " << copy << '\n';
    std::cout << "Original: " << value << '\n';
    std::cout << "Const copy: " << fixedCopy << '\n';
    return 0;
}
}
