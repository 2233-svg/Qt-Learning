// 20.08 span
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <span>
#include <vector>

#include "exercise.hpp"
#include "check.hpp"

namespace reference20 {
std::vector<int> span_middle(std::vector<int> values) {
    lab::require(values.size() >= 4, "至少需要四个元素");
    auto middle = std::span<int>(values).subspan(1,3); // vector 本身没有 subspan。
    for (int& value : middle) value *= 2;
    return values;
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "20.08", "span", "修改视图，原容器变为 {1,4,6,8,5}",
        [] { lesson_check::run(reference20::span_middle); },
        [] { lesson_check::run(practice20::span_middle); });
}