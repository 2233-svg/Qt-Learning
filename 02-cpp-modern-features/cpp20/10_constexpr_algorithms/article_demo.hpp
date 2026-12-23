#pragma once

// C++20 中可以用标准算法在编译期查找、排序和求和。
#include <algorithm>
#include <array>
#include <iostream>
#include <numeric>

namespace article {
inline int run()
{
    constexpr std::array sorted = [] {
        std::array values{3, 1, 4, 1, 5, 9};
        std::sort(values.begin(), values.end()); // sort 修改数组，返回 void。
        return values;
    }();

    constexpr int sum = std::accumulate(sorted.begin(), sorted.end(), 0);
    static_assert(std::find(sorted.begin(), sorted.end(), 4) != sorted.end());
    std::cout << "Sorted:";
    for (int value : sorted) {
        std::cout << ' ' << value;
    }
    std::cout << "\nSum: " << sum << '\n';
    return 0;
}
}
