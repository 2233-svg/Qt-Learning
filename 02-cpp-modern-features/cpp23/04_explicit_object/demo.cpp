// 23.04 显式对象参数
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include "../../common/features23.hpp"

#include "exercise.hpp"
#include "check.hpp"

namespace reference23 {
int explicit_object() {
#if LAB_HAS_EXPLICIT_OBJECT
    struct Box {
        int data;
        int value(this const Box& self) { return self.data; } // 无尾部 const。
    };
    return Box{42}.value();
#else
    throw lab::Unsupported("编译器未实现显式对象参数。");
#endif
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "23.04", "显式对象参数", "this const Box& self 读取 42",
        [] { lesson_check::run(reference23::explicit_object); },
        [] { lesson_check::run(practice23::explicit_object); });
}