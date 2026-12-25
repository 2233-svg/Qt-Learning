// 学习目标：理解 map 按键排序与 emplace 不覆盖已有键。
// 动手实验：把 key 从 8 改成 6，对比插入结果与遍历顺序。
// 运行前预测：第二次插入键 8 会改掉原名字吗？
// 验收：默认插入失败，按 3、8、10 遍历。

#include "lesson_trace.hpp"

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
