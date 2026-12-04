#pragma once
#include "../../common/lab.hpp"
#include <initializer_list>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), 10, "初始化列表求和");
}
}
