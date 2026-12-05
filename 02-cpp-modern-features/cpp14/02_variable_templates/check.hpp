#pragma once
#include "../../common/lab.hpp"
#include <cmath>

namespace lesson_check {
template<class Function>
void run(Function f) {

            lab::require(std::abs(f(2)-12.566370614359172) < 1e-10, "面积错误"); lab::equal(f(0), 0., "零半径");
}
}
