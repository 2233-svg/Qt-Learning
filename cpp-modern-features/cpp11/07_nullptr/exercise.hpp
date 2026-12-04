#pragma once
#include "../../common/lab.hpp"
#include <string>

namespace practice11 {
// 11.07：定义 int 和 const char* 两个重载；nullptr 应选中指针重载。
inline std::string nullptr_overload() { throw lab::Pending(); }
}
