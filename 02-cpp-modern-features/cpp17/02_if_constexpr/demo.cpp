// 17.02 if constexpr
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <type_traits>
#include <string>

#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
template<class T> std::string kind(const T&) {
    if constexpr (std::is_integral_v<T>) return "integer";
    else if constexpr (std::is_floating_point_v<T>) return "floating";
    else return "other";
}
std::string classify() { return kind(1) + ":" + kind(2.5) + ":" + kind(std::string("hi")); }
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "17.02", "if constexpr", "分类 integer:floating:other",
        [] { lesson_check::run(reference17::classify); },
        [] { lesson_check::run(practice17::classify); });
}