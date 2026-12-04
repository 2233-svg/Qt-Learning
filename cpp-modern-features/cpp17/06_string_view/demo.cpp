// 17.06 string_view
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <string_view>
#include <string>

#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
std::string_view first_word(std::string_view text) { return text.substr(0, text.find(' ')); }
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "17.06", "string_view", "切出 hello，视图仍指向原字符串",
        [] { lesson_check::run(reference17::first_word); },
        [] { lesson_check::run(practice17::first_word); });
}