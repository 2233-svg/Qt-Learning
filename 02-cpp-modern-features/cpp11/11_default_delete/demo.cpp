// 11.11 default / delete
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <type_traits>

#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
struct NonCopyable {
    NonCopyable() = default;
    NonCopyable(const NonCopyable&) = delete;
    NonCopyable& operator=(const NonCopyable&) = delete;
};
bool noncopyable() {
    static_assert(std::is_default_constructible<NonCopyable>::value, "可默认构造");
    return !std::is_copy_constructible<NonCopyable>::value && !std::is_copy_assignable<NonCopyable>::value;
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "11.11", "default / delete", "默认可构造，禁止复制构造和赋值",
        [] { lesson_check::run(reference11::noncopyable); },
        [] { lesson_check::run(practice11::noncopyable); });
}