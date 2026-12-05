#pragma once
#include "../../common/lab.hpp"
#include <vector>

namespace lesson_check {
template<class Function>
void run(Function f) {

            lab::equal(f({1,2,3}), 6, "累加错误"); lab::equal(f({}), 0, "空容器错误");
}
}
