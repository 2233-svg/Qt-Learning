#pragma once

// 斐波那契生成器每次交出一个值，然后暂停到下一次 next()。
#include "generator.hpp"

#include <iostream>

namespace article {
inline reference20::Generator fibonacci()
{
    int current = 0;
    int next = 1;
    for (int i = 0; i < 10; ++i) {
        co_yield current; // 局部变量保留在协程帧中，下次从这里继续。
        const int sum = current + next;
        current = next;
        next = sum;
    }
}

inline int run()
{
    auto numbers = fibonacci(); // 函数体将在第一次 next() 时运行。
    std::cout << "Fibonacci:";
    while (numbers.next()) {
        std::cout << ' ' << numbers.value();
    }
    std::cout << '\n';
    return 0;
}
}
