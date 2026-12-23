#pragma once

// std::print 将格式化后的结果直接写入标准输出。
#include <iostream>
#include <version>

#if defined(__cpp_lib_print) && __cpp_lib_print >= 202207L
#include <print>
#endif

namespace article {
inline int run()
{
#if defined(__cpp_lib_print) && __cpp_lib_print >= 202207L
    std::print("Greeting: Hello, {}!\n", "World");
    std::print("Decimal/octal/hex: {:d} {:o} {:x}\n", 10, 10, 10);
    std::print("Padded number: {:04}\n", 42);
    return 0;
#else
    std::cout << "SKIP: std::print is unavailable in this standard library.\n";
    return 77;
#endif
}
}
