// 20.07 format
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <version>
#if defined(__cpp_lib_format) && __cpp_lib_format >= 201907L
#include <format>
#endif

#include "exercise.hpp"
#include "check.hpp"

namespace reference20 {
std::string format_text() {
#if defined(__cpp_lib_format) && __cpp_lib_format >= 201907L
    return std::format("Pi={:.2f}; id={:05}", 3.14159, 42);
#else
    throw lab::Unsupported("标准库未实现 std::format；请更新工具链。");
#endif
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "20.07", "format", "格式化 Pi=3.14; id=00042",
        [] { lesson_check::run(reference20::format_text); },
        [] { lesson_check::run(practice20::format_text); });
}