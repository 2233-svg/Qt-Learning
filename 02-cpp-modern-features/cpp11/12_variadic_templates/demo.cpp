// 11.12 变参模板
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <sstream>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
// 只有一个值时选中这个重载，写出最后一项并结束递归。
template<class T> void append(std::ostream& out, const T& value) { out << value; }
// class... Rest 接收零个或多个类型，const Rest&... rest 为这些类型分别声明引用参数。
template<class T, class... Rest>
void append(std::ostream& out, const T& first, const Rest&... rest) {
    // 先输出第一个值，再用 rest... 展开剩下的实参。每次递归都少一个值。
    out << first << ' '; append(out, rest...);
}
std::string variadic_text() {
    // ostringstream 把输出写进内存。调用 str() 时取出拼好的字符串。
    std::ostringstream out;
    append(out, 1, "hello", 3);
    return out.str();
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "11.12", "变参模板", "递归展开输出 1 hello 3",
        [] { lesson_check::run(reference11::variadic_text); },
        [] { lesson_check::run(practice11::variadic_text); });
}
