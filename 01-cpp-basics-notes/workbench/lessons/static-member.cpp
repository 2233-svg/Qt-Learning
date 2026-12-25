#include "lesson_trace.hpp"  // 把观察值送到右侧。

struct Ticket {
    inline static int issued = 0;
    int id;

    explicit Ticket(int number) : id(number) { ++issued; }
};

int main()
{
    const Ticket first(3), second(5);
    lesson::step("读取对象字段与共享计数", {{"first.id", lesson::number(first.id)},
        {"second.id", lesson::number(second.id)}, {"issued", lesson::number(Ticket::issued)}});
}
