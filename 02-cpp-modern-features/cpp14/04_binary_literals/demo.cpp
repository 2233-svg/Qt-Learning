// 14.04 二进制与数字分隔符
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference14 {
// 0b 表示二进制。单引号只分隔数字，方便阅读，10101100 的十进制值是 172。
int readable_literals() { return 0b1010'1100 + 1'000'000; }
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "14.04", "二进制与数字分隔符", "172 + 1000000 = 1000172",
        [] { lesson_check::run(reference14::readable_literals); },
        [] { lesson_check::run(practice14::readable_literals); });
}
