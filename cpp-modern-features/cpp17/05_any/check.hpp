#pragma once
#include "../../common/lab.hpp"
#include <any>
#include <string>

namespace lesson_check {
template<class Function>
void run(Function f) {

            lab::equal(f(42), 42, "整数读取"); lab::equal(f(std::string("hi")), -1, "错误类型"); lab::equal(f(std::any{}), -1, "空值");
}
}
