// 20.10 constexpr 算法
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <algorithm>
#include <array>
#include <numeric>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference20 {
constexpr auto sorted_values() {
    std::array values{3,1,4,1,5,9};
    // C++20 的 std::sort 可以在常量求值中排序。此处排序的是函数内部的数组。
    std::sort(values.begin(),values.end());
    return values;
}
std::string constexpr_algorithms() {
    // 用 constexpr 初始化迫使编译器运行上面的排序。后面的静态检查还会在编译期执行查找和求和。
    constexpr auto sorted = sorted_values();
    static_assert(sorted[0] == 1 && sorted[5] == 9);
    static_assert(std::accumulate(sorted.begin(),sorted.end(),0) == 23);
    static_assert(std::find(sorted.begin(),sorted.end(),4) != sorted.end());
    std::string text;
    for (int value : sorted) { if (!text.empty()) text += ','; text += std::to_string(value); }
    return text;
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "20.10", "constexpr 算法", "编译期排序 1,1,3,4,5,9，求和 23",
        [] { lesson_check::run(reference20::constexpr_algorithms); },
        [] { lesson_check::run(practice20::constexpr_algorithms); });
}
