#pragma once
#include "../../common/lab.hpp"
#include <atomic>
#include <condition_variable>
#include <mutex>
#include <thread>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::require(f(), "未观察到停止");
}
}
