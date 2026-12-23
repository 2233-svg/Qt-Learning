// 23.05 likely / unlikely（C++20）
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference23 {
int branch_hint(int value) {
    // [[unlikely]] 提示编译器该分支较少发生，[[likely]] 提示另一分支较常发生。条件本身仍决定执行哪一支。
    if (value < 0) [[unlikely]] { return 0; }
    else [[likely]] { return value; }
} // 提示不改变程序语义，也不保证一定加速。
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "23.05", "likely / unlikely（C++20）", "提示不改语义：-1->0，0->0，7->7",
        [] { lesson_check::run(reference23::branch_hint); },
        [] { lesson_check::run(practice23::branch_hint); });
}
