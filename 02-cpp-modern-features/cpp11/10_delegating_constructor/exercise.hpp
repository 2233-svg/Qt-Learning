#pragma once
#include "../../common/lab.hpp"
#include <string>
#include <utility>

namespace practice11 {
// 11.10：用委托构造定义 Person，默认构造得到 Unknown:0:Beijing。
inline std::string default_person() { throw lab::Pending(); }
}
