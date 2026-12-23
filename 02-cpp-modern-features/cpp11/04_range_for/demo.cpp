// 11.04 范围 for
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <vector>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
// values 按值接收，示例修改的是函数自己的容器。
std::vector<int> double_values(std::vector<int> values) {
    // 每次迭代让 value 成为当前元素的引用。乘以 2 会写回容器，去掉 & 则只会改每次循环的副本。
    for (auto& value : values) value *= 2;
    return values;
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "11.04", "范围 for", "{1,-2,3} -> {2,-4,6}",
        [] { lesson_check::run(reference11::double_values); },
        [] { lesson_check::run(practice11::double_values); });
}
