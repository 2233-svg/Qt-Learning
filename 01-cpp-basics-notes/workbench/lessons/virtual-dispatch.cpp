#include "lesson_trace.hpp"  // 把观察值送到右侧。

struct Shape {
    virtual ~Shape() = default;
    virtual const char* name() const { return "shape"; }
};
struct Small : Shape { const char* name() const override { return "small"; } };
struct Large : Shape { const char* name() const override { return "large"; } };

void print(const Shape& shape)
{
    lesson::step("调用同一接口", {{"实现", shape.name()}});
}

int main()
{
    Small smallShape;
    Large largeShape;
    print(smallShape);
    print(largeShape);
}
