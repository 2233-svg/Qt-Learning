#pragma once

// 用三种声明方式遍历同一个 vector。
#include <iostream>
#include <vector>

namespace article {
inline int run()
{
    std::vector<int> values{1, 2, 3, 4, 5};
    std::cout << "Before:";
    for (int value : values) {
        std::cout << ' ' << value; // value 是元素的副本。
    }
    std::cout << '\n';

    for (auto& value : values) {
        value *= 2; // 引用指向原元素，赋值会改变 vector。
    }

    std::cout << "After:";
    for (const auto& value : values) {
        std::cout << ' ' << value; // 只读引用，适合避免复制大对象。
    }
    std::cout << '\n';
    return 0;
}
}
