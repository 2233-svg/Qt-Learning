#pragma once
#include "../../common/lab.hpp"
#include <version>

namespace lesson_check {
template<class Function>
void run(Function f) {
#if defined(__cpp_if_consteval) && __cpp_if_consteval >= 202106L
            
            lab::equal(f(5), 10, "运行期分支错误"); lab::equal(f(3), 6, "运行期分支错误");
#else
            (void)f; throw lab::Unsupported("编译器未实现 if consteval。");
#endif
}
}
