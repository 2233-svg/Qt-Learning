// 11.01 auto / decltype
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <vector>

#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
int deduce_sum(const std::vector<int>& values) {
    auto zero = 0;
    decltype(zero) total = 0;
    for (auto it = values.begin(); it != values.end(); ++it) total += *it;
    return total;
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "11.01", "auto / decltype", "累加 {1,2,3}=6，空输入=0",
        [] { lesson_check::run(reference11::deduce_sum); },
        [] { lesson_check::run(practice11::deduce_sum); });
}