#pragma once

// 枚举项属于各自的类型，同名也能明确区分。
#include <iostream>

namespace article {
enum class Color { Red, Green, Blue };
enum class Fruit { Red, Yellow };

inline int run()
{
    const Color color = Color::Red;
    const Fruit fruit = Fruit::Red;
    // enum class 不会隐式转换为 int。需要底层值时显式转换。
    std::cout << "Color::Red: " << static_cast<int>(color) << '\n';
    std::cout << "Fruit::Red: " << static_cast<int>(fruit) << '\n';
    return 0;
}
}
