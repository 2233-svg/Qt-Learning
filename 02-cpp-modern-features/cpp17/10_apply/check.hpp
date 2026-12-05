#pragma once
#include "../../common/lab.hpp"
#include <tuple>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), 60, "tuple 展开失败");
}
}
