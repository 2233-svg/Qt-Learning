#pragma once

// 用变量模板为不同类型生成各自的 pi 常量。
#include <iomanip>
#include <iostream>

namespace article {
template<class T>
constexpr T pi = static_cast<T>(3.141592653589793);

inline int run()
{
    std::cout << std::setprecision(12);
    std::cout << "pi<int>: " << pi<int> << '\n'; // 整数转换舍去小数部分。
    std::cout << "pi<float>: " << pi<float> << '\n';
    std::cout << "pi<double>: " << pi<double> << '\n';
    return 0;
}
}
