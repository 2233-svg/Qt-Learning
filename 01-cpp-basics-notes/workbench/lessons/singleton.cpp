#include "lesson_trace.hpp"  // 把观察值送到右侧。

struct Settings { int visits = 0; };

Settings& settings()
{
    static Settings instance;
    return instance;
}

int main()
{
    Settings& first = settings();
    ++first.visits;
    Settings& second = settings();
    second.visits += 2;
    lesson::step("同一个实例", {{"同一地址", lesson::yes(&first == &second)},
        {"first.visits", lesson::number(first.visits)}, {"second.visits", lesson::number(second.visits)}});
}
