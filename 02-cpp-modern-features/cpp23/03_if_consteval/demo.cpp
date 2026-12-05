// 23.03 if consteval
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <version>

#include "exercise.hpp"
#include "check.hpp"

namespace reference23 {
#if defined(__cpp_if_consteval) && __cpp_if_consteval >= 202106L
constexpr int compute(int value) {
    if consteval { return value * value; }
    else { return value + value; }
}
#endif
int evaluation_branch(int value) {
#if defined(__cpp_if_consteval) && __cpp_if_consteval >= 202106L
    static_assert(compute(5) == 25);
    return compute(value);
#else
    (void)value;
    throw lab::Unsupported("编译器未实现 if consteval。");
#endif
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "23.03", "if consteval", "编译期 5->25；运行时 5->10、3->6",
        [] { lesson_check::run(reference23::evaluation_branch); },
        [] { lesson_check::run(practice23::evaluation_branch); });
}