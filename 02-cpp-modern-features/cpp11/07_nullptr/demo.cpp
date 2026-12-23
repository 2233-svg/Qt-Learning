// 11.07 nullptr
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <string>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
std::string select(int) { return "integer"; }
std::string select(const char*) { return "pointer"; }
// nullptr 是空指针字面量，可以转换成 const char*。这里选中指针重载，返回 pointer。
std::string nullptr_overload() { return select(nullptr); }
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "11.07", "nullptr", "指针重载返回 pointer",
        [] { lesson_check::run(reference11::nullptr_overload); },
        [] { lesson_check::run(practice11::nullptr_overload); });
}
