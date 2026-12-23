// 11.05 Lambda
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <algorithm>
#include <vector>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
std::vector<int> filter_sort(std::vector<int> values, int threshold) {
    // lambda 的 [threshold] 按值捕获阈值，(int n) 每次接收一个元素。返回 true 表示该项要移除。
    // remove_if 把保留项移到前面并返回新的逻辑末尾。erase 再删除从该位置到原末尾的元素。
    values.erase(std::remove_if(values.begin(), values.end(),
        [threshold](int n) { return n <= threshold; }), values.end());
    // [] 没有捕获外部变量。比较器返回 a > b，表示大的元素应该排在小的元素前面。
    std::sort(values.begin(), values.end(), [](int a, int b) { return a > b; });
    return values;
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "11.05", "Lambda", "筛选 >3 并降序：{9,5,4}",
        [] { lesson_check::run(reference11::filter_sort); },
        [] { lesson_check::run(practice11::filter_sort); });
}
