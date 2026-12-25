#include "lesson_trace.hpp"  // 把观察值送到右侧。

struct Rate {
    virtual ~Rate() = default;
    virtual int value() const = 0;
};
struct FixedRate : Rate { int value() const override { return 6; } };

int main()
{
    FixedRate fixed;
    const Rate& rate = fixed;
    lesson::step("通过抽象接口调用", {{"value", lesson::number(rate.value())}});
}
