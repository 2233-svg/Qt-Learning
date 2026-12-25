#include "lesson_trace.hpp"  // 把观察值送到右侧。

int main()
{
    const int limit = 3;
    int total = 0;
    for (int i = 1; i <= limit; ++i) {
        total += i;
        lesson::step("完成一次累加", {{"i", lesson::number(i)}, {"total", lesson::number(total)}});
    }
}
