#include "lesson_trace.hpp"  // 把观察值送到右侧。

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
