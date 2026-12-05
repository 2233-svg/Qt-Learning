#pragma once
#include "../../common/lab.hpp"
#include <concepts>
#include <string>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::require(f(), "约束检查失败");
}
}
