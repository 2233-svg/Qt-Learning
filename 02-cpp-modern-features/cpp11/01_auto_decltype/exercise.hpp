#pragma once
#include "../../common/lab.hpp"
#include <vector>

namespace practice11 {
// 删除 throw 后填写实现；参考 同目录 demo.cpp。
// 11.01：用 auto 遍历、decltype 推导累加器；空输入返回 0。
inline int deduce_sum(const std::vector<int>& values) { 
	auto zero = 0;
	decltype(zero) total = 0;
	for (auto it = values.begin(); it != values.end(); ++it) {
		total += *it;
	}
	return total;
}
}
