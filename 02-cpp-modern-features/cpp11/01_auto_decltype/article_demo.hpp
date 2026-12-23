#pragma once

// 用初始值推导类型，再用 decltype 取得已经声明的类型。
#include <iostream>
#include <string>
#include <type_traits>
#include <vector>

namespace article {
inline int run()
{
    auto number = 10;
    auto pi = 3.14;
    auto text = std::string("hi");
    decltype(number) another = 20; // another 和 number 都是 int。
    static_assert(std::is_same<decltype(pi), double>::value, "pi is double");

    const std::vector<int> values{1, 2, 3};
    std::cout << "auto: " << number << ", " << pi << ", " << text << '\n';
    std::cout << "decltype: " << another << '\n';
    std::cout << "Iterators:";
    for (auto it = values.begin(); it != values.end(); ++it) {
        std::cout << ' ' << *it; // it 的类型由 begin() 的返回值决定。
    }
    std::cout << '\n';
    return 0;
}
}
