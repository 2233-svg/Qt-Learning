#pragma once
#include "../../common/lab.hpp"
#include <optional>

namespace practice17 {
// 17.03：id==1 返回 100，其他 id 返回 nullopt。
// optional<int> 用来区分查到一个整数和没有查到。
inline std::optional<int> find_id(int) { throw lab::Pending(); }
}
