// 14.02 变量模板
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <cmath>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference14 {
// 这是变量模板。L 后缀表示 long double，static_cast<T> 把初始值显式转换为指定类型。
template<class T> constexpr T pi = static_cast<T>(3.14159265358979323846L);
// pi<double> 是变量模板的 double 版本，constexpr 表示这个圆周率值可用于编译期计算。
double circle_area(double r) { return pi<double> * r * r; }
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "14.02", "变量模板", "半径 0 的面积为 0，半径 2 约为 12.56637",
        [] { lesson_check::run(reference14::circle_area); },
        [] { lesson_check::run(practice14::circle_area); });
}
