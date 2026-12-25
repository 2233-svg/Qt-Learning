// 学习目标：从构造与析构观测局部对象的生命周期。
// 动手实验：交换 inner 与 last 的声明顺序，重跑。
// 运行前预测：外层对象何时析构？
// 验收：默认 last 先析构，inner 次之，outer 最后。

#include "lesson_trace.hpp"

struct Session {
    const char* name;
    explicit Session(const char* label) : name(label)
    {
        lesson::step("构造资源对象", {{"对象", name}});
    }
    ~Session() { lesson::step("析构资源对象", {{"对象", name}}); }
};

int main()
{
    Session outer("外层");
    {
        Session inner("内层");
        Session last("最后创建");
    }
    lesson::step("已经退出内层作用域", {{"仍在作用域内", outer.name}});
}
