#pragma once

// [] 是捕获列表，() 内是调用时收到的参数。
#include <algorithm>
#include <iostream>
#include <vector>

namespace article {
inline int run()
{
    auto twice = [](int value) { return value * 2; };
    int multiplier = 3;
    auto byValue = [multiplier](int value) { return value * multiplier; };
    auto byReference = [&multiplier](int value) { return value * multiplier; };

    multiplier = 10;
    std::cout << "No capture: " << twice(5) << '\n';
    std::cout << "Value capture: " << byValue(5) << '\n';          // 仍然使用 3。
    std::cout << "Reference capture: " << byReference(5) << '\n'; // 读取当前的 10。

    std::vector<int> values{3, 1, 4, 1, 5, 9};
    // sort 每次选两个元素，将它们作为 left 和 right 传给 Lambda。
    std::sort(values.begin(), values.end(), [](int left, int right) {
        return left > right;
    });
    const auto count = std::count_if(values.begin(), values.end(), [](int value) {
        return value > 3;
    });
    std::cout << "Largest: " << values.front() << '\n';
    std::cout << "Greater than 3: " << count << '\n';
    return 0;
}
}
