// 11.06 初始化列表
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <initializer_list>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
struct Basket {
    int sum;
    // initializer_list<int> 接收花括号内的一组整数。: sum(0) 在执行构造函数体之前将成员初始化为 0。
    Basket(std::initializer_list<int> list) : sum(0) { for (int value : list) sum += value; }
};
// 这组数字作为一个 list 传给构造函数，循环逐项累加。构造结束时 b.sum 是 10。
int initializer_total() { Basket b{1, 2, 3, 4}; return b.sum; }
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "11.06", "初始化列表", "initializer_list 构造累加得到 10",
        [] { lesson_check::run(reference11::initializer_total); },
        [] { lesson_check::run(practice11::initializer_total); });
}
