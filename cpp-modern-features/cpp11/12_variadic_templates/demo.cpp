// 11.12 变参模板
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <sstream>

#include "exercise.hpp"
#include "check.hpp"

namespace reference11 {
template<class T> void append(std::ostream& out, const T& value) { out << value; }
template<class T, class... Rest>
void append(std::ostream& out, const T& first, const Rest&... rest) {
    out << first << ' '; append(out, rest...);
}
std::string variadic_text() {
    std::ostringstream out;
    append(out, 1, "hello", 3);
    return out.str();
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "11.12", "变参模板", "递归展开输出 1 hello 3",
        [] { lesson_check::run(reference11::variadic_text); },
        [] { lesson_check::run(practice11::variadic_text); });
}