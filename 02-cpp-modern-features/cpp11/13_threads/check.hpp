#pragma once
#include "../../common/lab.hpp"
#include <mutex>
#include <thread>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), 2000, "计数错误");
}
}
