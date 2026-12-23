// 14.03 constexpr 循环
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference14 {
// C++14 起 constexpr 函数可以定义局部变量和使用循环。这里逐次相乘算阶乘。
constexpr int factorial(int n) {
    int result = 1;
    for (int i = 2; i <= n; ++i) result *= i;
    return result;
}
int constexpr_loop() {
    // static_assert 要求在编译期求值，所以 factorial(0) 和 factorial(5) 都在编译时执行。
    static_assert(factorial(0) == 1 && factorial(5) == 120, "编译期循环");
    return factorial(6);
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "14.03", "constexpr 循环", "循环计算 6!=720",
        [] { lesson_check::run(reference14::constexpr_loop); },
        [] { lesson_check::run(practice14::constexpr_loop); });
}
