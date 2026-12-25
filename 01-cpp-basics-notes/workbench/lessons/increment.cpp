#include "lesson_trace.hpp"  // 把观察值送到右侧。

int main()
{
    int score = 3;
    const int result = score++;
    lesson::step("核对表达式和变量", {{"result", lesson::number(result)}, {"score", lesson::number(score)}});
}
