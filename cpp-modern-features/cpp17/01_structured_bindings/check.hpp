#pragma once
#include "../../common/lab.hpp"

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), 50, "应修改原对象");
}
}
