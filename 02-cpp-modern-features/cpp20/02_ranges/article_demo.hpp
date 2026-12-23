#pragma once

// 先筛出奇数，再将奇数翻倍，最后排序得到的数字。
#include <algorithm>
#include <iostream>
#include <ranges>
#include <vector>

namespace article {
inline int run()
{
    const std::vector<int> numbers{5, 2, 8, 1, 9, 3};
    auto doubled = numbers
        | std::views::filter([](int number) { return number % 2 != 0; })
        | std::views::transform([](int number) { return number * 2; });

    // 遍历时才筛选和翻倍。排序要先得到一个可修改且能随机访问的容器。
    std::vector<int> sorted;
    for (int number : doubled) {
        sorted.push_back(number);
    }
    std::ranges::sort(sorted);

    std::cout << "Sorted:";
    for (int number : sorted) {
        std::cout << ' ' << number;
    }
    std::cout << '\n';

    std::cout << "First five:";
    for (int number : std::views::iota(1) | std::views::take(5)) {
        std::cout << ' ' << number;
    }
    std::cout << '\n';
    return 0;
}
}
