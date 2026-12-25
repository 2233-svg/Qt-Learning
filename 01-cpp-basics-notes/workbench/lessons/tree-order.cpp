#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <set>

int main()
{
    std::set<int> keys;
    for (int key : {8, 3, 10, 8}) {
        const bool inserted = keys.insert(key).second;
        lesson::step("插入", {{"key", lesson::number(key)}, {"新增", lesson::yes(inserted)},
            {"size", lesson::number(keys.size())}});
    }
    for (int key : keys)
        lesson::step("按键遍历", {{"key", lesson::number(key)}});
}
