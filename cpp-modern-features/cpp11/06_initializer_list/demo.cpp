// 11.06 初始化列表
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <initializer_list>

#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
struct Basket {
    int sum;
    Basket(std::initializer_list<int> list) : sum(0) { for (int value : list) sum += value; }
};
int initializer_total() { Basket b{1, 2, 3, 4}; return b.sum; }
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "11.06", "初始化列表", "initializer_list 构造累加得到 10",
        [] { lesson_check::run(reference11::initializer_total); },
        [] { lesson_check::run(practice11::initializer_total); });
}