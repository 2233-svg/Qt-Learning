// 17.01 结构化绑定
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"

#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
int binding() {
    struct Point { int x; int y; };
    Point point{10,20};
    auto [copy_x, copy_y] = point;
    auto& [x,y] = point;
    x = 30; // 从 C++17 起就可以用引用结构化绑定修改原值。
    lab::equal(copy_x + copy_y, 30, "副本仍为原值");
    return x + y;
}
}

int main(int argc, char** argv) {
    return lab::run(argc, argv, "17.01", "结构化绑定", "引用绑定把 x 改成 30，最终 x+y=50",
        [] { lesson_check::run(reference17::binding); },
        [] { lesson_check::run(practice17::binding); });
}