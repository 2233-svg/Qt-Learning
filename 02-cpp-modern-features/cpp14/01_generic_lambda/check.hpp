#pragma once
#include "../../common/lab.hpp"
#include <string>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), "3:ab", "泛型相加失败");
}
}
