// 14.02 变量模板
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <cmath>

#include "exercise.hpp"
#include "check.hpp"

namespace reference14 {
template<class T> constexpr T pi = static_cast<T>(3.14159265358979323846L);
double circle_area(double r) { return pi<double> * r * r; }
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "14.02", "变量模板", "半径 0 的面积为 0，半径 2 约为 12.56637",
        [] { lesson_check::run(reference14::circle_area); },
        [] { lesson_check::run(practice14::circle_area); });
}