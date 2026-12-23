// 17.06 string_view
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <string_view>
#include <string>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
// string_view 只记录字符的位置和长度，复制视图不会复制字符。原字符串必须在视图使用期间有效。
// find(' ') 返回第一个空格的位置。substr 从 0 取这么多个字符，得到借用原数据的新视图。
// 找不到空格时 find 返回 npos，substr 会取到末尾。
std::string_view first_word(std::string_view text) { return text.substr(0, text.find(' ')); }
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "17.06", "string_view", "切出 hello，视图仍指向原字符串",
        [] { lesson_check::run(reference17::first_word); },
        [] { lesson_check::run(practice17::first_word); });
}
