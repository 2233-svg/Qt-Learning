#include "lesson_trace.hpp"

int main()
{
    int score = 3;
    lesson::step("初始化", {{"类型", "int"}, {"score", lesson::number(score)}});
    score += 2;
    lesson::step("累加", {{"score", lesson::number(score)}});
}
