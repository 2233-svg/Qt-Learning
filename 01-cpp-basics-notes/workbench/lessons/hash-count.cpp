#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <string>
#include <unordered_map>

int main()
{
    std::unordered_map<std::string, int> counts;
    for (const std::string word : {"red", "blue", "red"}) {
        ++counts[word];
        lesson::step("更新这一项", {{"词", word}, {"次数", lesson::number(counts[word])},
            {"唯一词数", lesson::number(counts.size())}});
    }
}
