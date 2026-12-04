#pragma once
#include "../../common/lab.hpp"
#include <span>
#include <vector>

namespace lesson_check {
template<class Function>
void run(Function f) {

            lab::equal(f({1,2,3,4,5}), std::vector<int>({1,4,6,8,5}), "切片修改错误");
}
}
