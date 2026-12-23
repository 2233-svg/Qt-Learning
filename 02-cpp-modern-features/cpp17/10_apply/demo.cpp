// 17.10 apply
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <tuple>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
// apply 把 tuple 里的元素按顺序变成函数参数。这里等同于用 10、20、30 调用求和 lambda。
int apply_tuple() { return std::apply([](int a,int b,int c) { return a+b+c; }, std::tuple{10,20,30}); }
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "17.10", "apply", "展开 tuple 并求和 = 60",
        [] { lesson_check::run(reference17::apply_tuple); },
        [] { lesson_check::run(practice17::apply_tuple); });
}
