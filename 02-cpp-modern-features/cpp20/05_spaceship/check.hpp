#pragma once
#include "../../common/lab.hpp"
#include <compare>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::require(f(), "比较错误");
}
}
