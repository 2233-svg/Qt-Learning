#pragma once
#include "../../common/lab.hpp"
#include "../../common/features23.hpp"

namespace lesson_check {
template<class Function>
void run(Function f) {
#if LAB_HAS_EXPLICIT_OBJECT
            lab::equal(f(), 42, "读取失败");
#else
            (void)f; throw lab::Unsupported("编译器未实现显式对象参数。");
#endif
}
}
