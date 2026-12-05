#pragma once
#include "../../common/lab.hpp"
#include <type_traits>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::require(f(), "类型约束错误");
}
}
