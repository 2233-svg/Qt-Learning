#pragma once
#include "../../common/lab.hpp"

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), 1000172, "字面量错误");
}
}
