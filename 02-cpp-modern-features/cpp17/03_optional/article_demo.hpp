#pragma once

// optional<int> 表示找到一个整数，或没有查到任何值。
#include <iostream>
#include <optional>

namespace article {
inline std::optional<int> findById(int id)
{
    if (id == 1)
        return 100;

    return std::nullopt;
}

inline int run()
{
    if (const auto found = findById(1)) {
        std::cout << "Found: " << *found << '\n';
    }
    // 查不到时给默认值。对空 optional 直接调用 value() 会抛异常。
    std::cout << "Missing ID fallback: " << findById(999).value_or(-1) << '\n';
    return 0;
}
}
