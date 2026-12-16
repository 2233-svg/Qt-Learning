#pragma once
#include "../../common/lab.hpp"
#include <any>
#include <string>

namespace practice17 {
// 17.05：用指针形式 any_cast<int> 安全读取；类型不匹配/空值返回 -1。
// const std::any& 是只读引用。这个占位参数目前没有名字，实现时可给它起名为 value。
inline int safe_any(const std::any&) { throw lab::Pending(); }
}
