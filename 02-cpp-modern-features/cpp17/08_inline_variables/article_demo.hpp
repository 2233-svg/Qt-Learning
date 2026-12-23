#pragma once

// 头文件里的 inline 变量可以被多个 .cpp 包含，且表示同一个对象。
#include "config.hpp"

#include <iostream>

namespace article {
inline int run()
{
    // config.cpp 也包含 config.hpp，并通过函数返回该变量的地址。
    std::cout << "Max connections: " << config17::max_connections << '\n';
    std::cout << "Same address in two files: " << std::boolalpha
              << (&config17::max_connections == config17::address_from_other_file()) << '\n';
    return 0;
}
}
