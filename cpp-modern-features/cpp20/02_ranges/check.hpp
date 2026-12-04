#pragma once
#include "../../common/lab.hpp"
#include <algorithm>
#include <ranges>
#include <vector>

namespace lesson_check {
template<class Function>
void run(Function f) {

            lab::equal(f({5,2,8,1,9,3}), std::vector<int>({2,6,10,18}), "管道结果错误");
            lab::equal(f({-3,-2,-1}), std::vector<int>({-6,-2}), "负奇数处理"); lab::equal(f({}), std::vector<int>(), "空输入");
}
}
