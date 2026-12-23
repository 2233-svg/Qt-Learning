#pragma once

// C++20 允许常量求值期间使用 vector，分配的存储需在求值结束前释放。
#include <iostream>
#include <vector>

namespace article {
constexpr int total()
{
    std::vector<int> values{1, 2, 3};
    values.push_back(4);
    int sum = 0;
    for (int value : values) {
        sum += value;
    }
    return sum; // 返回普通整数；局部 vector 在此处销毁。
}

inline int run()
{
    constexpr int result = total();
    static_assert(result == 10);
    std::cout << "Compile-time sum: " << result << '\n';
    return 0;
}
}
