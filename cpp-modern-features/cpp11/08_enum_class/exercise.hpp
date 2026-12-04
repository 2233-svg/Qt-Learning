#pragma once
#include "../../common/lab.hpp"
#include <type_traits>

namespace practice11 {
// 11.08：定义 enum class Status { idle, running }，显式转换 running 为 int。
inline int enum_value() { throw lab::Pending(); }
}
