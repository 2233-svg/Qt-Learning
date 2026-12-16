#pragma once
#include "../../common/lab.hpp"
#include <any>
#include <string>

namespace lesson_check {
template<class Function>
void run(Function f) {

            // f 的参数是 const std::any&。42 和 string 会先包装成临时 any，std::any{} 则显式构造空盒子。
            lab::equal(f(42), 42, "整数读取"); lab::equal(f(std::string("hi")), -1, "错误类型"); lab::equal(f(std::any{}), -1, "空值");
}
}
