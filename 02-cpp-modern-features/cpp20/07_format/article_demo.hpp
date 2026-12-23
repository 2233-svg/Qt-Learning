#pragma once

// std::format 返回格式化后的字符串，{} 中可以指定进制、对齐和精度。
#include <iostream>
#include <version>

#if defined(__cpp_lib_format) && __cpp_lib_format >= 201907L
#include <format>
#endif

namespace article {
inline int run()
{
#if defined(__cpp_lib_format) && __cpp_lib_format >= 201907L
    std::cout << std::format("Greeting: Hello, {}!\n", "World");
    std::cout << std::format("Decimal/octal/hex: {:d} {:o} {:x}\n", 10, 10, 10);
    std::cout << std::format("Pi: {:.2f}\n", 3.14159); // 保留两位小数。
    std::cout << std::format("ID: {:0>5}\n", 42);      // 左侧补 0，宽度为 5。
    return 0;
#else
    std::cout << "SKIP: std::format is unavailable in this standard library.\n";
    return 77;
#endif
}
}
