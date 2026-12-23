#pragma once

// auto 形参使同一个 Lambda 能接收不同类型。
#include <iostream>
#include <string>

namespace article {
inline int run()
{
    auto add = [](const auto& left, const auto& right) { return left + right; };
    std::cout << "int: " << add(1, 2) << '\n';
    std::cout << "double: " << add(1.5, 2.5) << '\n';
    // 让操作数拥有字符串拼接语义，两个字符串字面量不能直接相加。
    std::cout << "string: " << add(std::string("a"), std::string("b")) << '\n';
    return 0;
}
}
