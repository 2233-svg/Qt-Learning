// 20.05 三路比较
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"
#include <compare>

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference20 {
struct Point {
    int x, y;
    // 默认的三路比较按成员声明顺序比较，先比 x，x 相等才比 y。<、> 等比较可使用这个结果。
    auto operator<=>(const Point&) const = default; // 默认 <=> 同时生成 ==。
};
bool compare_points() {
    return Point{1,2} < Point{1,3} && Point{1,2} == Point{1,2} && Point{1,2} != Point{2,1};
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "20.05", "三路比较", "默认 <=> 提供字典序与相等比较",
        [] { lesson_check::run(reference20::compare_points); },
        [] { lesson_check::run(practice20::compare_points); });
}
