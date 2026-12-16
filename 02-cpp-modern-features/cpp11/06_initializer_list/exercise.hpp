#pragma once
#include "../../common/lab.hpp"
#include <initializer_list>

namespace practice11 {
// 11.06：定义 initializer_list<int> 构造的类，计算 {1,2,3,4} 之和。
	struct str
	{
		int sum;
		str(std::initializer_list<int> list) : sum(0)
		{
			for (int v: list)
			{
				sum += v;
			}
		}
	};
inline int initializer_total() { 
	str s{1,2,3,4};
	return s.sum;
}
}
