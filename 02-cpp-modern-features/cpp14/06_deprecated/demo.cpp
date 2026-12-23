// 14.06 deprecated
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference14 {
// deprecated 属性标记旧接口。编译器看到调用时可以给出弃用提示，函数原本的行为不变。
[[deprecated("use modern_api instead")]] int old_api() { return 0; }
int modern_api() {
#ifdef LAB_SHOW_DEPRECATED
    (void)old_api(); // 配置 -DLAB_SHOW_DEPRECATED=ON 观察诊断，不作为失败测试。
#endif
    return 42;
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "14.06", "deprecated", "新 API 返回 42；可选择开启旧 API 警告",
        [] { lesson_check::run(reference14::modern_api); },
        [] { lesson_check::run(practice14::modern_api); });
}
