#pragma once
#include "../../common/lab.hpp"
#include <variant>
#include <type_traits>
#include <string>

namespace practice17 {
// 17.04：用 std::visit 将 variant 中的 int 或 string 转成文本。
// 参数以只读引用传入，variant 中此时存着 int 或 string 中的一种。
inline std::string visit_value(const std::variant<int,std::string>&) { throw lab::Pending(); }
}
