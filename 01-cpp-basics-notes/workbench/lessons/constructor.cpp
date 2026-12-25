#include "lesson_trace.hpp"  // 把观察值送到右侧。

class Ticket {
public:
    explicit Ticket(int number) : number_(number) {}
    int number() const { return number_; }

private:
    const int number_;
};

int main()
{
    Ticket ticket(4);
    lesson::step("构造完成", {{"票号", lesson::number(ticket.number())}});
}
