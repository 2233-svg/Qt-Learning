// 23.01 expected
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <version>
#include <string>
#if defined(__cpp_lib_expected) && __cpp_lib_expected >= 202202L
#include <expected>
#endif

#include "exercise.hpp"
#include "check.hpp"

namespace reference23 {
#if defined(__cpp_lib_expected) && __cpp_lib_expected >= 202202L
std::expected<int,std::string> divide(int a, int b) {
    if (b == 0) return std::unexpected(std::string("division by zero"));
    return a / b; // std::errc 中不存在 division_by_zero。
}
#endif
#if !defined(__cpp_lib_expected) || __cpp_lib_expected < 202202L
int divide(int, int) { throw lab::Unsupported("标准库未实现 expected。"); }
#endif
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "23.01", "expected", "10/2=5，除零返回带错误文本的 unexpected",
        [] { lesson_check::run(reference23::divide); },
        [] { lesson_check::run(practice23::divide); });
}