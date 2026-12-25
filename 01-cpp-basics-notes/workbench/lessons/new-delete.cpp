#include "lesson_trace.hpp"  // 把观察值送到右侧。

int main()
{
    int* value = new int(7);
    lesson::step("分配并读取", {{"值", lesson::number(*value)}});
    delete value;
    value = nullptr; // 不读取已经释放的对象。
    lesson::step("释放并重置", {{"指针为空", lesson::yes(value == nullptr)}});
}
