#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <cstddef>

struct Record {
    char grade;
    int score;
    char flag;
};

int main()
{
    lesson::step("读取本机布局", {{"sizeof", lesson::number(sizeof(Record))},
        {"score 偏移", lesson::number(offsetof(Record, score))},
        {"flag 偏移", lesson::number(offsetof(Record, flag))}});
}
