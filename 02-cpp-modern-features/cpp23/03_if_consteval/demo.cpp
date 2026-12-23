// 23.03 if consteval
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <version>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference23 {
#if defined(__cpp_if_consteval) && __cpp_if_consteval >= 202106L
constexpr int compute(int value) {
    // if consteval 检查本次调用是否正在进行常量求值。编译期分支算平方，普通运行时分支算两倍。
    if consteval { return value * value; }
    else { return value + value; }
}
#endif
int evaluation_branch(int value) {
#if defined(__cpp_if_consteval) && __cpp_if_consteval >= 202106L
    // static_assert 强制在编译期求值，所以这里得到 25。下方用普通函数参数调用时走运行时分支。
    static_assert(compute(5) == 25);
    return compute(value);
#else
    (void)value;
    throw lab::Unsupported("编译器未实现 if consteval。");
#endif
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "23.03", "if consteval", "编译期 5->25；运行时 5->10、3->6",
        [] { lesson_check::run(reference23::evaluation_branch); },
        [] { lesson_check::run(practice23::evaluation_branch); });
}
