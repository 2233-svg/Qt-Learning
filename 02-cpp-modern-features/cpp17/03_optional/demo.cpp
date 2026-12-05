// 17.03 optional
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <optional>

#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
std::optional<int> find_id(int id) { if (id == 1) return 100; return std::nullopt; }
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "17.03", "optional", "命中返回 100，未命中返回空，可提供默认值",
        [] { lesson_check::run(reference17::find_id); },
        [] { lesson_check::run(practice17::find_id); });
}