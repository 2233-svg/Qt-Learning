#pragma once
#include "../../common/lab.hpp"
#include <filesystem>

namespace lesson_check {
template<class Function>
void run(Function f) {
lab::equal(f(), "file.txt:.txt", "路径解析错误");
}
}
