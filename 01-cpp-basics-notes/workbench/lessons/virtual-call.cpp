// 学习目标：通过同一接口比较动态派发和按值复制。
// 动手实验：把 StudentTicket 的价格改成 2，比较两项。
// 运行前预测：副本中还保留派生类部分吗？
// 验收：引用返回 5，基类副本返回 10。

#include "lesson_trace.hpp"

struct Ticket {
    virtual ~Ticket() = default;
    virtual int price() const { return 10; }
};
struct StudentTicket : Ticket {
    int price() const override { return 5; }
};

int main()
{
    StudentTicket discount;
    const Ticket& reference = discount;
    const Ticket copy = discount; // 只拷贝基类部分，copy 的实际类型是 Ticket。
    lesson::step("比较基类引用与按值复制", {{"引用调用", lesson::number(reference.price())},
        {"副本调用", lesson::number(copy.price())}});
}
