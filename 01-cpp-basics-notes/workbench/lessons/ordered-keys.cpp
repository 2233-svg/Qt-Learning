#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <map>
#include <string>

int main()
{
    std::map<int, std::string> names{{8, "先插入"}, {3, "第二项"}, {10, "第三项"}};
    const int key = 8;
    const bool inserted = names.emplace(key, "新名字").second;
    lesson::step("尝试插入", {{"键", lesson::number(key)}, {"插入成功", lesson::yes(inserted)}});
    for (const auto& [id, name] : names)
        lesson::step("按键遍历", {{"键", lesson::number(id)}, {"值", name}});
}
