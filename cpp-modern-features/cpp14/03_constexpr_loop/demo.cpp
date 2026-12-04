// 14.03 constexpr 循环
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"

#include "exercise.hpp"
#include "check.hpp"

namespace reference14 {
constexpr int factorial(int n) {
    int result = 1;
    for (int i = 2; i <= n; ++i) result *= i;
    return result;
}
int constexpr_loop() {
    static_assert(factorial(0) == 1 && factorial(5) == 120, "编译期循环");
    return factorial(6);
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "14.03", "constexpr 循环", "循环计算 6!=720",
        [] { lesson_check::run(reference14::constexpr_loop); },
        [] { lesson_check::run(practice14::constexpr_loop); });
}