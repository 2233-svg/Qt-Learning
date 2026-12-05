#pragma once
#include "../../common/lab.hpp"
#include <algorithm>
#include <vector>

namespace lesson_check {
template<class Function>
void run(Function f) {

            lab::equal(f({3,1,4,1,5,9},3), std::vector<int>({9,5,4}), "筛选排序错误");
            lab::equal(f({2,2},2), std::vector<int>(), "边界应严格大于");
}
}
