// 11.05 Lambda
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <algorithm>
#include <vector>

#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
std::vector<int> filter_sort(std::vector<int> values, int threshold) {
    values.erase(std::remove_if(values.begin(), values.end(),
        [threshold](int n) { return n <= threshold; }), values.end());
    std::sort(values.begin(), values.end(), [](int a, int b) { return a > b; });
    return values;
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "11.05", "Lambda", "筛选 >3 并降序：{9,5,4}",
        [] { lesson_check::run(reference11::filter_sort); },
        [] { lesson_check::run(practice11::filter_sort); });
}