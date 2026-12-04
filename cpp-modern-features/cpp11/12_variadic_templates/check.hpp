#pragma once
#include "../../common/lab.hpp"
#include <sstream>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), "1 hello 3", "参数包展开错误");
}
}
