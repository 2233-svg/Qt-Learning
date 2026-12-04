#pragma once
#include "../../common/lab.hpp"

namespace practice23 {
// 23.05：likely/unlikely 实际属于 C++20；对负数返回0，非负数原样返回。
inline int branch_hint(int) { throw lab::Pending(); }
}
