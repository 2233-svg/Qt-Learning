#pragma once
#include "../../common/lab.hpp"
#include <version>
#include <vector>
#if defined(__cpp_lib_mdspan) && __cpp_lib_mdspan >= 202207L
#include <mdspan>
#endif

namespace lesson_check {
template<class Function>
void run(Function f) {
#if defined(__cpp_lib_mdspan) && __cpp_lib_mdspan >= 202207L
            lab::equal(f(), std::vector<int>({3,6}), "矩阵索引错误");
#else
            (void)f; throw lab::Unsupported("标准库未实现 std::mdspan。");
#endif
}
}
