// 23.02 print
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <version>
#include <cstdio>
#include <memory>
#if defined(__cpp_lib_print) && __cpp_lib_print >= 202207L
#include <print>
#endif

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference23 {
// FILE* 指向已经打开的 C 文件流。调用者传入目标流，决定打印到屏幕还是文件。
void print_message(std::FILE* stream) {
#if defined(__cpp_lib_print) && __cpp_lib_print >= 202207L
    // print 直接把格式化结果写入 stream。{} 替换成 C++23，{:04} 把 42 补零成 0042。
    std::print(stream, "Hello, {}! {:04}\n", "C++23", 42);
#else
    (void)stream;
    throw lab::Unsupported("标准库未实现 std::print。");
#endif
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "23.02", "print", "向 FILE* 输出 Hello, C++23! 0042（自动读取验证）",
        [] { lesson_check::run(reference23::print_message); },
        [] { lesson_check::run(practice23::print_message); });
}
