#pragma once
#include "../../common/lab.hpp"
#include <vector>
#include <numeric>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), 10, "编译期求和错误");
}
}
