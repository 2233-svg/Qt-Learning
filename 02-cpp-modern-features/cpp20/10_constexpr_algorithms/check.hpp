#pragma once
#include "../../common/lab.hpp"
#include <algorithm>
#include <array>
#include <numeric>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), "1,1,3,4,5,9", "排序错误");
}
}
