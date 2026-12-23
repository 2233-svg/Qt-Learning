// 14.05 decltype(auto)
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <type_traits>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference14 {
// decltype(auto) 按 decltype 规则推导返回类型。这里 (value) 是左值，所以返回 int&。
decltype(auto) access(int& value) { return (value); }
int preserve_reference() {
    int value = 10;
    // 按值的 auto 推导出 int，copy 得到独立副本。
    auto copy = access(value);
    // decltype(auto) 保留 access 返回的 int&。给 ref 赋值会修改原变量。
    decltype(auto) ref = access(value);
    static_assert(std::is_same<decltype(ref), int&>::value, "保留引用");
    ref = 20;
    lab::equal(copy, 10, "auto 副本不应变化");
    return value;
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "14.05", "decltype(auto)", "引用修改原值为 20，auto 副本仍为 10",
        [] { lesson_check::run(reference14::preserve_reference); },
        [] { lesson_check::run(practice14::preserve_reference); });
}
