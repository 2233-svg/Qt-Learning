#pragma once
#include "../../common/lab.hpp"
#include <version>
#include <string>
#if defined(__cpp_lib_expected) && __cpp_lib_expected >= 202202L
#include <expected>
#endif

namespace practice23 {
// 23.01：用 expected<int,string>，b==0 返回 unexpected("division by zero")。
// 测试不涉及 INT_MIN/-1 溢出；普通整数除法向零截断。
#if defined(__cpp_lib_expected) && __cpp_lib_expected >= 202202L
// expected 的第一个类型是成功值的类型，第二个是错误值的类型。
inline std::expected<int,std::string> divide(int, int) { throw lab::Pending(); }
#else
inline int divide(int, int) { throw lab::Unsupported("标准库未实现 expected。"); }
#endif
}
