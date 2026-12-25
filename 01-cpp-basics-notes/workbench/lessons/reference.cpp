#include "lesson_trace.hpp"  // 把观察值送到右侧。

void addByValue(int points) { points += 2; }
void addByReference(int& points) { points += 2; }

int main()
{
    int score = 7;
    addByValue(score);
    lesson::step("按值传参后", {{"调用方的 score", lesson::number(score)}});
    addByReference(score);
    lesson::step("按引用传参后", {{"调用方的 score", lesson::number(score)}});
}
