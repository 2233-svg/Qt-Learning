#include "lesson_trace.hpp"  // 把观察值送到右侧。

int main()
{
    int remaining = 1;
    if (remaining > 0)
        lesson::step("还有任务", {{"剩余", lesson::number(remaining)}});
    else
        lesson::step("任务已完成", {{"剩余", lesson::number(remaining)}});
}
