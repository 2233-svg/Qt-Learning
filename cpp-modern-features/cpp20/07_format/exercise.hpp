#pragma once
#include "../../common/lab.hpp"
#include <version>
#if defined(__cpp_lib_format) && __cpp_lib_format >= 201907L
#include <format>
#endif

namespace practice20 {
// 20.07：使用 std::format 返回 "Pi=3.14; id=00042"；不支持时抛 lab::Unsupported。
inline std::string format_text() { throw lab::Pending(); }
}
