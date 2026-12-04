#pragma once
#include "../../common/lab.hpp"
#include <memory>
#include <utility>

namespace practice14 {
// 14.07（补充）：make_unique(7)，以初始化捕获把 unique_ptr 移入 lambda，返回 7。
inline int move_capture() { throw lab::Pending(); }
}
