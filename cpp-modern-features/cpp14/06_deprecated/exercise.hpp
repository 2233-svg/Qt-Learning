#pragma once
#include "../../common/lab.hpp"

namespace practice14 {
// 14.06：定义 [[deprecated("use modern_api")]] 的旧函数和替代函数，默认只调用新函数返回 42。
inline int modern_api() { throw lab::Pending(); }
}
