#pragma once
#include "../../common/lab.hpp"
#include <memory>
#include <utility>

namespace practice11 {
// 11.02：unique_ptr 转移后原指针为空；shared_ptr 复制计数为 2；释放后 weak_ptr 过期。
inline bool ownership() { throw lab::Pending(); }
}
