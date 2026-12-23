#pragma once

// 补充示例。初始化捕获可以把独占指针移动进 Lambda。
#include <iostream>
#include <memory>
#include <utility>

namespace article {
inline int run()
{
    auto pointer = std::make_unique<int>(7);
    auto read = [owned = std::move(pointer)] { return *owned; };
    std::cout << "Captured value: " << read() << '\n';
    std::cout << "Original empty: " << std::boolalpha << !pointer << '\n';
    return 0;
}
}
