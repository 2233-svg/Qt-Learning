#pragma once
#include "../../common/lab.hpp"
#include <memory>
#include <utility>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::require(f(), "所有权检查失败");
}
}
