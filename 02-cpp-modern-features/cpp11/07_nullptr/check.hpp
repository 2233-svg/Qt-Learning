#pragma once
#include "../../common/lab.hpp"
#include <string>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), "pointer", "重载选择错误");
}
}
