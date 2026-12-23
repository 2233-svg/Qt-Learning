// 17.01 结构化绑定
// 本文件只演示当前特性；自己的答案写在同目录 exercise.hpp。
#include "../../common/lab.hpp"

#include "article_demo.hpp"
#include "exercise.hpp"
#include "check.hpp"

namespace reference17 {
int binding() {
    struct Point { int x; int y; };
    Point point{10,20};
    // 结构化绑定按成员声明顺序绑定名字。这里先复制 point，再让两个名字分别对应副本的 x 和 y。
    auto [copy_x, copy_y] = point;
    // 加 & 后直接绑定原对象的成员。给 x 赋值会修改 point.x，副本仍是 10 和 20。
    auto& [x,y] = point;
    x = 30; // 从 C++17 起就可以用引用结构化绑定修改原值。
    lab::equal(copy_x + copy_y, 30, "副本仍为原值");
    return x + y;
}
}

int main(int argc, char** argv) {
    return lab::run(article::run, argc, argv, "17.01", "结构化绑定", "引用绑定把 x 改成 30，最终 x+y=50",
        [] { lesson_check::run(reference17::binding); },
        [] { lesson_check::run(practice17::binding); });
}
