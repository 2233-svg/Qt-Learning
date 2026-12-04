#pragma once
#include "../../common/lab.hpp"
#include <vector>
#include "generator.hpp"

namespace lesson_check {
template<class Function>
void run(Function f) {

            lab::equal(f(10), std::vector<int>({0,1,1,2,3,5,8,13,21,34}), "生成器错误");
            lab::equal(f(0), std::vector<int>(), "空序列"); lab::equal(f(1), std::vector<int>({0}), "单项序列");
}
}
