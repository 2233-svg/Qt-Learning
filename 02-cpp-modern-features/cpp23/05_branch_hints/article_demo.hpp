#pragma once

// [[likely]] 和 [[unlikely]] 从 C++20 起可用。这里只提示编译器哪条路径更常走。
#include <iostream>

namespace article {
inline int priority(int number)
{
    if (number < 0) [[unlikely]] {
        return 0;
    }
    return number;
}

inline bool isEven(int number)
{
    if (number % 2 == 0) [[likely]] {
        return true;
    }
    return false;
}

inline int run()
{
    std::cout << "Priority of -3: " << priority(-3) << '\n';
    std::cout << "Is 4 even: " << std::boolalpha << isEven(4) << '\n';
    return 0;
}
}
