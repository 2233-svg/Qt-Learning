// 17.04 variant / visit
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <variant>
#include <type_traits>
#include <string>

#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
std::string visit_value(const std::variant<int,std::string>& v) {
    return std::visit([](const auto& value) -> std::string {
        if constexpr (std::is_same_v<std::decay_t<decltype(value)>,std::string>) return value;
        else return std::to_string(value);
    }, v);
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "17.04", "variant / visit", "int 42 -> 42，string hello -> hello",
        [] { lesson_check::run(reference17::visit_value); },
        [] { lesson_check::run(practice17::visit_value); });
}