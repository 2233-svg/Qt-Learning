// 20.07 format
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <version>
// <version> 提供标准库特性宏。这里检查是否支持 format，再决定是否包含 <format>。
#if defined(__cpp_lib_format) && __cpp_lib_format >= 201907L
#include <format>
#endif

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference20 {
std::string format_text() {
#if defined(__cpp_lib_format) && __cpp_lib_format >= 201907L
    // format 返回新的字符串。{:.2f} 保留两位小数，{:05} 将整数左侧补 0 到至少五位。
    return std::format("Pi={:.2f}; id={:05}", 3.14159, 42);
#else
    throw lab::Unsupported("标准库未实现 std::format；请更新工具链。");
#endif
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "20.07", "format", "格式化 Pi=3.14; id=00042",
        [] { lesson_check::run(reference20::format_text); },
        [] { lesson_check::run(practice20::format_text); });
}
