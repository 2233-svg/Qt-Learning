#pragma once
#include "../../common/lab.hpp"
#include <string_view>
#include <string>

namespace practice17 {
// 17.06：用 string_view 返回首个空格前的视图；不得返回局部 string 的视图。
// 输入和返回值都是借用字符的视图。切片之后仍要保证原字符串有效。
inline std::string_view first_word(std::string_view) { throw lab::Pending(); }
}
