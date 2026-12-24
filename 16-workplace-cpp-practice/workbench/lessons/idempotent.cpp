#include "lesson_trace.hpp"
#include <set>

int main()
{
    int balance = 0;
    std::set<int> processed;
    for (const int id : {1, 1, 2}) {
        const bool applied = processed.insert(id).second;
        if (applied) balance += 10;
        lesson::step("接收请求", {{"请求 ID", lesson::number(id)}, {"已应用", lesson::yes(applied)},
            {"余额", lesson::number(balance)}});
    }
}
