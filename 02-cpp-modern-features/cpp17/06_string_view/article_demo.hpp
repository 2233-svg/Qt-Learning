#pragma once

// string_view 借用字符，可以切出片段而无需分配新的字符串。
#include <algorithm>
#include <iostream>
#include <string>
#include <string_view>

namespace article {
inline int run()
{
    const std::string text = "hello world";
    std::string_view view = text; // text 必须活得至少和 view 一样久。
    std::cout << "First word: " << view.substr(0, 5) << '\n';
    std::cout << "Second word: " << view.substr(6) << '\n';
    std::cout << "Occurrences of l: " << std::count(view.begin(), view.end(), 'l') << '\n';
    return 0;
}
}
