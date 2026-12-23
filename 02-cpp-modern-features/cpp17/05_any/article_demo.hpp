#pragma once

// any 每次保存一个可复制的值，取值时需要指定实际存入的类型。
#include <any>
#include <iostream>
#include <string>
#include <vector>

namespace article {
inline int run()
{
    std::any value = 10;
    std::cout << "int: " << std::any_cast<int>(value) << '\n';

    value = std::string("hello"); // 新值替换旧的 int。
    if (const auto* text = std::any_cast<std::string>(&value)) {
        std::cout << "string: " << *text << '\n';
    }

    value = std::vector<int>{1, 2, 3};
    std::cout << "Vector size: " << std::any_cast<const std::vector<int>&>(value).size() << '\n';
    // 指针形式类型不匹配时返回 nullptr，值或引用形式会抛出 bad_any_cast。
    std::cout << "Wrong type returns null: " << std::boolalpha
              << (std::any_cast<int>(&value) == nullptr) << '\n';
    return 0;
}
}
