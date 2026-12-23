#pragma once

// variant 每次保存一个备选类型的值。visit 把当前的值传给 Lambda。
#include <iostream>
#include <string>
#include <variant>

namespace article {
inline int run()
{
    std::variant<int, double, std::string> value = 10;
    if (std::holds_alternative<int>(value)) {
        std::cout << "Read int: " << std::get<int>(value) << '\n';
    }

    // Lambda 的 item 在每次 visit 中接收实际保存的值。
    auto print = [](const auto& item) { std::cout << "Visit: " << item << '\n'; };
    std::visit(print, value); // item 是 const int&。
    value = 3.14;
    std::visit(print, value); // item 是 const double&。
    value = std::string("hello");
    std::visit(print, value); // item 是 const std::string&。
    return 0;
}
}
