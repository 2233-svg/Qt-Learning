// 11.09 constexpr
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"

#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
constexpr int factorial(int n) { return n <= 1 ? 1 : n * factorial(n - 1); }
int factorial_value() {
    static_assert(factorial(5) == 120, "编译期验证");
    return factorial(6);
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "11.09", "constexpr", "编译期阶乘 5!=120，6!=720",
        [] { lesson_check::run(reference11::factorial_value); },
        [] { lesson_check::run(practice11::factorial_value); });
}