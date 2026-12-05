// 14.07 make_unique 与初始化捕获
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <memory>
#include <utility>

#include "exercise.hpp"
#include "check.hpp"

namespace reference14 {
int move_capture() {
    auto resource = std::make_unique<int>(7);
    auto read = [owned = std::move(resource)] { return *owned; };
    lab::require(!resource, "捕获后原指针应为空");
    return read();
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "14.07", "make_unique 与初始化捕获", "把独占所有权移入 lambda，读出 7",
        [] { lesson_check::run(reference14::move_capture); },
        [] { lesson_check::run(practice14::move_capture); });
}