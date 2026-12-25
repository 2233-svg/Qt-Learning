// 学习目标：区分返回新对象、修改操作数、静态计数。
// 动手实验：把 bob.count 的初值改成 8；再额外计算一次 alice+bob。
// 运行前预测：多一个 Points 对象会自动多一次 additions 吗？
// 验收：默认结果 7，两个操作数不变，共享计数 1。

#include "lesson_trace.hpp"

struct Points {
    int count;
    inline static int additions = 0;
    Points operator+(Points right) const
    {
        ++additions;
        return {count + right.count};
    }
};

int main()
{
    const Points alice{3};
    const Points bob{4};
    const Points combined = alice + bob;
    lesson::step("operator+ 返回新对象", {{"alice", lesson::number(alice.count)},
        {"bob", lesson::number(bob.count)}, {"combined", lesson::number(combined.count)},
        {"类共享的调用数", lesson::number(Points::additions)}});
}
