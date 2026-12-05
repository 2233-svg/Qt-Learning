#pragma once
#include "../../common/lab.hpp"
#include <vector>
#include "generator.hpp"

namespace practice20 {
// 20.03：使用 generator.hpp 的 Generator，编写 co_yield 生成器；返回前 n 项斐波那契。
// 测试范围 n=0..10，不要求处理整数溢出。
inline std::vector<int> fibonacci(int) { throw lab::Pending(); }
}
