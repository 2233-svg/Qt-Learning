#pragma once
#include "../../common/lab.hpp"
#include <vector>

namespace practice11 {
// 11.04：使用 auto& 范围 for 原地翻倍，返回修改后的容器。
inline std::vector<int> double_values(std::vector<int> values) {
    for (auto& value : values) {
        value *= value;
    }
    return values;
}
}
