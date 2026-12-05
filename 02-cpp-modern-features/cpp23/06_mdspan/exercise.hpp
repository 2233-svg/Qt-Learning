#pragma once
#include "../../common/lab.hpp"
#include <version>
#include <vector>
#if defined(__cpp_lib_mdspan) && __cpp_lib_mdspan >= 202207L
#include <mdspan>
#endif

namespace practice23 {
// 23.06：用平坦 int[6] 和 mdspan<int,extents<size_t,2,3>> 读取两行第三列，返回 {3,6}。
inline std::vector<int> matrix_column() { throw lab::Pending(); }
}
