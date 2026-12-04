#pragma once
#include "../../common/lab.hpp"
#include <version>
#if defined(__cpp_lib_format) && __cpp_lib_format >= 201907L
#include <format>
#endif

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), "Pi=3.14; id=00042", "格式错误");
}
}
