// 11.09 constexpr
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
// constexpr 允许函数参与编译期求值。C++11 的写法使用单个 return，用递归完成 5 × 4 × 3 × 2 × 1。
constexpr int factorial(int n) { return n <= 1 ? 1 : n * factorial(n - 1); }
int factorial_value() {
    // static_assert 要求编译期常量，因此这里编译器必须算出 factorial(5)。
    static_assert(factorial(5) == 120, "编译期验证");
    return factorial(6);
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "11.09", "constexpr", "编译期阶乘 5!=120，6!=720",
        [] { lesson_check::run(reference11::factorial_value); },
        [] { lesson_check::run(practice11::factorial_value); });
}
