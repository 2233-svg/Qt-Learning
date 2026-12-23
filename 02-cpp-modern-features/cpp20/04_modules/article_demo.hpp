#pragma once

// 调用方先 import practice.math，便可使用模块中的 export 函数。
#include <iostream>

namespace article {
inline int run()
{
    // add 和 square 已导出。square 内部调用了未导出的 multiply。
    std::cout << "add(3, 4): " << add(3, 4) << '\n';
    std::cout << "square(5): " << square(5) << '\n';
    return 0;
}
}
