#include "lesson_trace.hpp"

int main()
{
    struct Delivery { virtual int cost() const = 0; virtual ~Delivery() = default; };
    struct Courier : Delivery { int cost() const override { return 8; } };
    struct Pickup : Delivery { int cost() const override { return 0; } };
    Courier courier;
    Pickup pickup;
    const auto show = [](const Delivery& delivery) {
        lesson::step("调用统一接口", {{"cost", lesson::number(delivery.cost())}});
    };
    show(courier);
    show(pickup);
}
