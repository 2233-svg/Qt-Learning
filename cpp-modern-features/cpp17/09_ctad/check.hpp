#pragma once
#include "../../common/lab.hpp"
#include <tuple>
#include <type_traits>
#include <utility>
#include <vector>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), 3, "CTAD 失败");
}
}
