#pragma once
#include "../../common/lab.hpp"
#include <any>
#include <string>

namespace practice17 {
// 17.05：用指针形式 any_cast<int> 安全读取；类型不匹配/空值返回 -1。
inline int safe_any(const std::any&) { throw lab::Pending(); }
}
