#include "lesson_trace.hpp"  // 把观察值送到右侧。

int main()
{
    int count = 7;
    const int groupSize = 3;
    lesson::step("按每组三个分配", {{"完整组", lesson::number(count / groupSize)},
        {"剩余", lesson::number(count % groupSize)}});
}
