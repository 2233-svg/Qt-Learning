#pragma once

// expected 要么保存成功值，要么保存可以检查的错误信息。
#include <iostream>
#include <limits>
#include <string>
#include <version>

#if defined(__cpp_lib_expected) && __cpp_lib_expected >= 202202L
#include <expected>
#endif

namespace article {
#if defined(__cpp_lib_expected) && __cpp_lib_expected >= 202202L
inline std::expected<int, std::string> divide(int numerator, int denominator)
{
    if (denominator == 0)
        return std::unexpected(std::string("division by zero"));
    if (numerator == std::numeric_limits<int>::min() && denominator == -1)
        return std::unexpected(std::string("integer overflow"));

    return numerator / denominator;
}
#endif

inline int run()
{
#if defined(__cpp_lib_expected) && __cpp_lib_expected >= 202202L
    if (const auto result = divide(10, 2)) {
        std::cout << "Quotient: " << *result << '\n';
    }
    const auto failure = divide(10, 0);
    std::cout << "Error: " << failure.error() << '\n';
    std::cout << "Fallback: " << failure.value_or(-1) << '\n';
    return 0;
#else
    std::cout << "SKIP: std::expected is unavailable in this standard library.\n";
    return 77;
#endif
}
}
