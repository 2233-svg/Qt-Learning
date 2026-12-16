#pragma once
#include "../../common/lab.hpp"
#include <span>
#include <vector>

namespace practice20 {
// 20.08：构造 span 并对中间三个元素翻倍：{1,2,3,4,5}->{1,4,6,8,5}。
// 参数按值传进来。练习中的 span 借用函数自己的 vector，返回值是修改后的容器。
inline std::vector<int> span_middle(std::vector<int>) { throw lab::Pending(); }
}
