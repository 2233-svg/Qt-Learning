#pragma once
#include "../../common/lab.hpp"
#include "config.hpp"

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::require(f(), "跨翻译单元地址不相同");
}
}
