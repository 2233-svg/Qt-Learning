#pragma once
#include "../../common/lab.hpp"
#include <type_traits>

namespace practice14 {
// 14.05：定义返回 decltype(auto) 的访问器，修改外部变量 10 为 20。
inline int preserve_reference() { throw lab::Pending(); }
}
