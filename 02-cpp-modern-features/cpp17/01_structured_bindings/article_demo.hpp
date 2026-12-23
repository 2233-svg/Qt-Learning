#pragma once

// 把 pair、tuple、数组或结构体中的成员绑定为具名变量。
#include <iostream>
#include <string>
#include <tuple>
#include <utility>

namespace article {
struct Point { int x; int y; };

inline int run()
{
    const std::pair<int, std::string> pair{1, "one"};
    auto [number, word] = pair; // 值绑定，底层对象是 pair 的副本。
    const auto [count, pi, text] = std::make_tuple(1, 3.14, "hi");
    int values[]{1, 2, 3};
    const auto& [first, second, third] = values;

    Point point{10, 20};
    auto& [x, y] = point; // 引用绑定，可以直接修改 point 的成员。
    x = 30;
    std::cout << "Pair: " << number << ' ' << word << '\n';
    std::cout << "Tuple: " << count << ' ' << pi << ' ' << text << '\n';
    std::cout << "Array: " << first << ' ' << second << ' ' << third << '\n';
    std::cout << "Point: " << point.x << ", " << y << '\n';
    return 0;
}
}
