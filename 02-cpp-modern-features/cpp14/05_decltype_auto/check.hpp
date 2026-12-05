#pragma once
#include "../../common/lab.hpp"
#include <type_traits>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), 20, "引用丢失");
}
}
