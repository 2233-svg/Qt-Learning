// 17.08 inline 变量
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include "config.hpp"

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
bool inline_variable() {
    // 左边在本 .cpp 取变量地址，右边通过 config.cpp 取地址。相等说明两处访问的是同一个变量。
    return &config17::max_connections == config17::address_from_other_file();
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "17.08", "inline 变量", "跨两个 .cpp 获取的地址相同",
        [] { lesson_check::run(reference17::inline_variable); },
        [] { lesson_check::run(practice17::inline_variable); });
}
