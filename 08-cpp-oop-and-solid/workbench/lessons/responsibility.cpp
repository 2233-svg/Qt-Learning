#include "lesson_trace.hpp"

int main()
{
    const auto priceAfterDiscount = [](int price) { return price * 80 / 100; };
    const int price = 100;
    lesson::step("计算前", {{"原价", lesson::number(price)}});
    lesson::step("计算后", {{"展示金额", lesson::number(priceAfterDiscount(price))}});
}
