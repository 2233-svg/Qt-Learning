#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <map>

int main()
{
    std::map<int, int> scores{{3, 5}};
    const int key = 7;
    const bool present = scores.find(key) != scores.end();
    lesson::step("find 后", {{"找到", lesson::yes(present)}, {"size", lesson::number(scores.size())}});
    const int score = scores[key];
    lesson::step("下标访问后", {{"score", lesson::number(score)}, {"size", lesson::number(scores.size())}});
}
