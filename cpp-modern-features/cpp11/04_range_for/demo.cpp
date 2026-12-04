// 11.04 范围 for
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <vector>

#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
std::vector<int> double_values(std::vector<int> values) {
    for (auto& value : values) value *= 2;
    return values;
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "11.04", "范围 for", "{1,-2,3} -> {2,-4,6}",
        [] { lesson_check::run(reference11::double_values); },
        [] { lesson_check::run(practice11::double_values); });
}