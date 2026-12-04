#pragma once
#include "../../common/lab.hpp"
#include <memory>
#include <type_traits>
#include <utility>

namespace practice11 {
// 11.03：定义不可拷贝、可 noexcept 移动的资源类；移动保留 42，源对象失去所有权。
inline bool move_resource() { throw lab::Pending(); }
}
