#include "lesson_trace.hpp"  // 把观察值送到右侧。

const char* kind(int) { return "int"; }
const char* kind(double) { return "double"; }

int main()
{
    lesson::step("查看选中的参数类型", {{"第一次", kind(3)}, {"第二次", kind(3.5)}});
}
