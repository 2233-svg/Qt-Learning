// 17.05 any
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <any>
#include <string>

#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
int safe_any(const std::any& value) {
    const int* result = std::any_cast<int>(&value);
    return result ? *result : -1;
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "17.05", "any", "安全读取整数，错误类型和空值返回 -1",
        [] { lesson_check::run(reference17::safe_any); },
        [] { lesson_check::run(practice17::safe_any); });
}