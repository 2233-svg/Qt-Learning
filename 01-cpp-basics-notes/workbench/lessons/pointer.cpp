#include "lesson_trace.hpp"  // 把观察值送到右侧。

int main()
{
    int score = 3;
    int* position = &score;
    lesson::step("解引用前", {{"score", lesson::number(score)}, {"可用", lesson::yes(position != nullptr)}});
    if (position)
        *position = 8;
    lesson::step("处理结束", {{"score", lesson::number(score)}});
}
