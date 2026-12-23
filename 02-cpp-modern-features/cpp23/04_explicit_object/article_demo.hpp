#pragma once

// C++23 可以在形参列表中显式声明当前对象。
#include "../../common/features23.hpp"

#include <iostream>

namespace article {
#if LAB_HAS_EXPLICIT_OBJECT
struct Point {
    int x;
    int y;

    // self 接收作为调用者的 point，const 写在这个形参上。
    void print(this const Point& self)
    {
        std::cout << "Point: " << self.x << ", " << self.y << '\n';
    }
};
#endif

inline int run()
{
#if LAB_HAS_EXPLICIT_OBJECT
    const Point point{10, 20};
    point.print();
    return 0;
#else
    std::cout << "SKIP: explicit object parameters are unavailable in this compiler.\n";
    return 77;
#endif
}
}
