#pragma once

// span 可以借用不同来源的连续元素，无需复制容器。
#include <array>
#include <iostream>
#include <span>
#include <vector>

namespace article {
inline void print(std::span<const int> values)
{
    for (int value : values) {
        std::cout << ' ' << value;
    }
    std::cout << '\n';
}

inline int run()
{
    const int raw[]{1, 2, 3};
    const std::array<int, 3> array{1, 2, 3};
    const std::vector<int> vector{1, 2, 3, 4, 5};
    std::cout << "Raw array:";
    print(raw);
    std::cout << "std::array:";
    print(array);
    std::cout << "Vector slice:";
    print(std::span{vector}.subspan(1, 3)); // 从下标 1 开始，取 3 个元素。
    return 0;
}
}
