#pragma once
#include "../../common/lab.hpp"
#include <vector>

namespace lesson_check {
template<class Function>
void run(Function f) {

            lab::equal(f({1,-2,3}), std::vector<int>({2,-4,6}), "应通过引用修改"); lab::equal(f({}), std::vector<int>(), "空输入");
}
}
