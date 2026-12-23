// 11.11 default / delete
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <type_traits>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
struct NonCopyable {
    // = default 请求编译器生成默认构造。= delete 禁止调用下面的拷贝构造和拷贝赋值。
    NonCopyable() = default;
    NonCopyable(const NonCopyable&) = delete;
    NonCopyable& operator=(const NonCopyable&) = delete;
};
bool noncopyable() {
    // 三个 is_... 类型特征分别检查能否默认构造、拷贝构造和拷贝赋值。
    static_assert(std::is_default_constructible<NonCopyable>::value, "可默认构造");
    return !std::is_copy_constructible<NonCopyable>::value && !std::is_copy_assignable<NonCopyable>::value;
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "11.11", "default / delete", "默认可构造，禁止复制构造和赋值",
        [] { lesson_check::run(reference11::noncopyable); },
        [] { lesson_check::run(practice11::noncopyable); });
}
