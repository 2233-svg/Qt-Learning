#pragma once
#include "../../common/lab.hpp"
#include <memory>
#include <type_traits>
#include <utility>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::require(f(), "移动失败");
}
}
