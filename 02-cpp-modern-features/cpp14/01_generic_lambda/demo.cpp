// 14.01 泛型 Lambda
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <string>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference14 {
std::string generic_add() {
    // 泛型 lambda 在每次调用时根据实参分别推导 a 和 b 的类型。int 相加得到数值，string 相加得到拼接文本。
    auto add = [](auto a, auto b) { return a + b; };
    // 字符串字面量是数组/指针，不能直接相加；显式使用 std::string。
    return std::to_string(add(1, 2)) + ":" + add(std::string("a"), std::string("b"));
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "14.01", "泛型 Lambda", "整数与字符串：3:ab",
        [] { lesson_check::run(reference14::generic_add); },
        [] { lesson_check::run(practice14::generic_add); });
}
