#pragma once

// nullptr 用于表示空指针，参与重载决议时能区分指针和整数。
#include <iostream>

namespace article {
inline const char* choose(int) { return "integer overload"; }
inline const char* choose(const char*) { return "pointer overload"; }

inline int run()
{
    std::cout << "0: " << choose(0) << '\n';
    std::cout << "nullptr: " << choose(nullptr) << '\n';
    return 0;
}
}
