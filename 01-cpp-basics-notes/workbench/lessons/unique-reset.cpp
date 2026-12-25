#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <memory>

struct Item { ~Item() { lesson::step("释放对象", {}); } };

int main()
{
    auto item = std::make_unique<Item>();
    item.reset();
    lesson::step("查看所有者", {{"指针为空", lesson::yes(!item)}});
}
