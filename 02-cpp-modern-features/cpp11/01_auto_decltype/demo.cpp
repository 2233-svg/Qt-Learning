// 11.01 auto / decltype
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <vector>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
// const vector<int>& 借用调用者的容器，不复制元素，函数只能读取它。
int deduce_sum(const std::vector<int>& values) {
    // auto 从初始值 0 推导出 int。下面 decltype(zero) 查询 zero 的声明类型，所以 total 也是 int。
    auto zero = 0;
    decltype(zero) total = 0;
    // begin 指向首元素，end 表示末尾之后。++it 移到下一项，*it 读取当前项。
    for (auto it = values.begin(); it != values.end(); ++it) total += *it;
    return total;
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "11.01", "auto / decltype", "累加 {1,2,3}=6，空输入=0",
        [] { lesson_check::run(reference11::deduce_sum); },
        [] { lesson_check::run(practice11::deduce_sum); });
}
