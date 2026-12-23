#pragma once

// = default 请求生成默认实现，= delete 让指定函数不可用。
#include <iostream>
#include <type_traits>

namespace article {
class NonCopyable {
public:
    NonCopyable() = default;
    NonCopyable(const NonCopyable&) = delete;            // 禁止拷贝构造。
    NonCopyable& operator=(const NonCopyable&) = delete; // 禁止拷贝赋值。
};

inline int run()
{
    std::cout << std::boolalpha;
    std::cout << "Default constructible: " << std::is_default_constructible<NonCopyable>::value << '\n';
    std::cout << "Copy constructible: " << std::is_copy_constructible<NonCopyable>::value << '\n';
    return 0;
}
}
