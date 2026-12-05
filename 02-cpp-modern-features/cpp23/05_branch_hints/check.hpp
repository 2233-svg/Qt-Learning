#pragma once
#include "../../common/lab.hpp"

namespace lesson_check {
template<class Function>
void run(Function f) {

            lab::equal(f(-1),0,"负数"); lab::equal(f(0),0,"零"); lab::equal(f(7),7,"正数");
}
}
