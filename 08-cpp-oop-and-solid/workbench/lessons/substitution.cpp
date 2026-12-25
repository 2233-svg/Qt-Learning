#include "lesson_trace.hpp"

int main()
{
    struct Delivery { virtual int cost() const = 0; virtual ~Delivery() = default; };
    struct Courier : Delivery { int cost() const override { return 8; } };
    struct Pickup : Delivery { int cost() const override { return 0; } };
    Courier courier;
    Pickup pickup;
    const auto show = [](const char* name, const Delivery& delivery) {
        // 两次都通过 Delivery& 调用，其具体实现由对象的实际类型决定。
        lesson::step("调用 Delivery::cost()", {{"实际对象", name}, {"费用", lesson::number(delivery.cost())}});
    };
    show("Courier 配送", courier);
    show("Pickup 自提", pickup);
}
