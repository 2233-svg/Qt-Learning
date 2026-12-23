#pragma once

// 花括号可初始化容器，也能调用接收 initializer_list 的构造函数。
#include <initializer_list>
#include <iostream>
#include <map>
#include <string>
#include <vector>

namespace article {
class Widget {
public:
    Widget(std::initializer_list<int> values)
    {
        std::cout << "Widget:";
        for (int value : values) {
            std::cout << ' ' << value;
        }
        std::cout << '\n';
    }
};

inline int run()
{
    const std::vector<int> numbers{1, 2, 3, 4, 5};
    const std::map<std::string, int> fruit{{"apple", 1}, {"banana", 2}};
    std::cout << "Vector size: " << numbers.size() << '\n';
    std::cout << "Bananas: " << fruit.at("banana") << '\n';
    Widget widget{1, 2, 3, 4}; // 整组整数作为一个参数传给构造函数。
    return 0;
}
}
