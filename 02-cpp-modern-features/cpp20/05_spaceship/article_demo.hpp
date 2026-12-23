#pragma once

// 三路比较可以在一次调用中区分小于、等于和大于。
#include <compare>
#include <iostream>

namespace article {
struct Point {
    int x;
    int y;

    // 按成员声明顺序比较，先比 x，再比 y。默认化 <=> 也提供 ==。
    auto operator<=>(const Point&) const = default;
};

inline int run()
{
    const Point first{1, 2};
    const Point second{1, 3};
    const auto order = first <=> second;
    std::cout << std::boolalpha;
    std::cout << "Less: " << (order < 0) << '\n';
    std::cout << "Equal: " << (first == second) << '\n';
    return 0;
}
}
