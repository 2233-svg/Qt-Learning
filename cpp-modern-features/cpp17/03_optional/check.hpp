#pragma once
#include "../../common/lab.hpp"
#include <optional>

namespace lesson_check {
template<class Function>
void run(Function f) {

            lab::equal(f(1).value_or(-1), 100, "命中错误"); lab::require(!f(999), "未命中应为空");
}
}
