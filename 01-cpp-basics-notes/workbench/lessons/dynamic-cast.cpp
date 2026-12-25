#include "lesson_trace.hpp"  // 把观察值送到右侧。

struct Shape { virtual ~Shape() = default; };
struct Circle : Shape {};

int main()
{
    Shape base;
    Circle circle;
    Shape* current = &base;
    const auto* result = dynamic_cast<Circle*>(current);
    lesson::step("检查转换结果", {{"是 Circle", lesson::yes(result != nullptr)}});
}
