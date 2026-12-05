#pragma once
#include "../../common/lab.hpp"
#include <type_traits>

namespace practice11 {
// 11.11：用 =default、=delete 定义不可拷贝类，通过 type_traits 验证。
inline bool noncopyable() { throw lab::Pending(); }
}
