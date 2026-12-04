#pragma once
#include "../../common/lab.hpp"
#include <string>
#include <utility>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), "Unknown:0:Beijing", "默认构造错误");
}
}
