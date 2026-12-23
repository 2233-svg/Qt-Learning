// 17.02 if constexpr
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <type_traits>
#include <string>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
// 编译器根据传入的参数推导 T。这里只用它的类型，所以 const T& 参数可以不写名字。
template<class T> std::string kind(const T&) {
    // is_integral_v<T> 和 is_floating_point_v<T> 在编译期判断 T 是不是整数或浮点类型。
    // if constexpr 按 T 选择要编译的分支。例如 kind(1) 的 T 是 int，会走第一个分支。
    if constexpr (std::is_integral_v<T>) return "integer";
    else if constexpr (std::is_floating_point_v<T>) return "floating";
    else return "other";
}
std::string classify() { return kind(1) + ":" + kind(2.5) + ":" + kind(std::string("hi")); }
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "17.02", "if constexpr", "分类 integer:floating:other",
        [] { lesson_check::run(reference17::classify); },
        [] { lesson_check::run(practice17::classify); });
}
