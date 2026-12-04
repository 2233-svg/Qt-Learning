#pragma once
#include "../../common/lab.hpp"
#include <version>

namespace practice23 {
// 23.03：定义 constexpr 函数，其中 if consteval 分支返回 x*x，否则返回 x+x。
// static_assert 验证编译期 5 ->25，本函数返回运行时 5 ->10。
inline int evaluation_branch(int) { throw lab::Pending(); }
}
