#pragma once

// 构造类模板对象时，编译器可以根据初始化参数推导模板实参。
#include <iostream>
#include <string>
#include <tuple>
#include <type_traits>
#include <utility>
#include <vector>

namespace article {
inline int run()
{
    std::pair pair{1, "hello"}; // pair<int, const char*>。
    std::tuple tuple{1, 2.0, std::string("hi")}; // 第三个元素是 std::string。
    std::vector numbers{1, 2, 3}; // vector<int>。
    static_assert(std::is_same_v<decltype(numbers), std::vector<int>>);

    std::cout << "Pair second: " << pair.second << '\n';
    std::cout << "Tuple third: " << std::get<2>(tuple) << '\n';
    std::cout << "Vector size: " << numbers.size() << '\n';
    return 0;
}
}
