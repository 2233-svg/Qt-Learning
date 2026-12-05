#pragma once
#include "../../common/lab.hpp"
#include <memory>
#include <utility>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), 7, "移动捕获错误");
}
}
