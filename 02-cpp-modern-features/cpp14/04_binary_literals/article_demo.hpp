#pragma once

// 0b 表示二进制。单引号用于分组，数值保持相同。
#include <iostream>

namespace article {
inline int run()
{
    constexpr int bits = 0b1010;
    constexpr int mask = 0b1010'1100;
    constexpr int million = 1'000'000;
    std::cout << "0b1010: " << bits << '\n';
    std::cout << "Grouped mask: " << mask << '\n';
    std::cout << "One million: " << million << '\n';
    return 0;
}
}
