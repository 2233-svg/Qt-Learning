#pragma once
#include "../../common/lab.hpp"
#include <variant>
#include <type_traits>
#include <string>

namespace lesson_check {
template<class Function>
void run(Function f) {

            lab::equal(f(42), "42", "整数分支"); lab::equal(f(std::string("hello")), "hello", "字符串分支");
}
}
