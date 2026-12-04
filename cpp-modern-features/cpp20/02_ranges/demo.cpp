// 20.02 Ranges
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <algorithm>
#include <ranges>
#include <vector>

#include "exercise.hpp"
#include "check.hpp"

namespace reference20 {
std::vector<int> ranges_pipeline(const std::vector<int>& source) {
    auto view = source | std::views::filter([](int x) { return x % 2 != 0; })
                       | std::views::transform([](int x) { return x * 2; });
    std::vector<int> result;
    for (int value : view) result.push_back(value);
    std::ranges::sort(result); // 没有 views::sort；排序是作用于容器的算法。
    return result;
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "20.02", "Ranges", "筛选奇数、翻倍、升序得到 {2,6,10,18}",
        [] { lesson_check::run(reference20::ranges_pipeline); },
        [] { lesson_check::run(practice20::ranges_pipeline); });
}