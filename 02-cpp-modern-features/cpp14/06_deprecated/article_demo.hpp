#pragma once

// [[deprecated]] 在调用旧函数时提供编译器诊断和迁移提示。
#include <iostream>

namespace article {
[[deprecated("Use newFunction instead")]]
inline int oldFunction() { return 42; }

inline int newFunction() { return 42; }

inline int run()
{
    // 取消下一行注释再编译，可以看到包含替代接口名称的弃用警告。
    // oldFunction();
    std::cout << "New function: " << newFunction() << '\n';
    return 0;
}
}
