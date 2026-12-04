#pragma once
#include "../../common/lab.hpp"
#include <type_traits>
#include <string>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), "integer:floating:other", "模板分类错误");
}
}
