// 17.04 variant / visit
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <variant>
#include <type_traits>
#include <string>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
// variant 可以在 int 和 string 之间切换，同一时刻只存一种。const & 让函数借用原对象并只读访问。
std::string visit_value(const std::variant<int,std::string>& v) {
    // visit 把当前存的值传给 lambda。const auto& 会推导成 const int& 或 const std::string&。
    return std::visit([](const auto& value) -> std::string {
        // decltype(value) 取参数的声明类型。这里 decay_t 去掉引用和 const，再用 is_same_v 比较类型。
        // if constexpr 只编译当前类型适用的分支。字符串直接返回，整数用 to_string 转成文本。
        if constexpr (std::is_same_v<std::decay_t<decltype(value)>,std::string>) return value;
        else return std::to_string(value);
    }, v);
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "17.04", "variant / visit", "int 42 -> 42，string hello -> hello",
        [] { lesson_check::run(reference17::visit_value); },
        [] { lesson_check::run(practice17::visit_value); });
}
