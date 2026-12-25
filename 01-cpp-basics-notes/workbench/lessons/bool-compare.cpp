#include "lesson_trace.hpp"  // 把观察值送到右侧。

int main()
{
    int score = 58;
    lesson::step("比较相同的界限", {{"score", lesson::number(score)},
        {"score >= 60", lesson::yes(score >= 60)}, {"score > 60", lesson::yes(score > 60)}});
}
