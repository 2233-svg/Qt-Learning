#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>
#include <type_traits>
#include <utility>

// 本节路线：构造函数建立对象初态 -> 初始化列表 -> 默认/拷贝/禁止拷贝。
namespace note_demos {

namespace lesson04 {

struct Part {
    // explicit 禁止 int 被隐式当作 Part；调用处必须明确写出构造意图。
    explicit Part(int value) : value(value) {}
    int value;
};

class Record {
public:
    // 冒号后的初始化列表直接构造成员；const 成员和没有默认构造函数的成员必须在这里初始化。
    // 真正初始化顺序由成员声明顺序决定，而不是冒号后列表的书写顺序。
    Record() : id_(0), name_("未命名"), part_(1) {}
    // std::move 允许把 name 参数的 string 资源交给成员，避免再复制一份字符缓冲区。
    Record(int id, std::string name, int part)
        : id_(id), name_(std::move(name)), part_(part) {}
    // =default 请求编译器生成逐成员拷贝，避免手写重复成员复制代码。
    Record(const Record&) = default;

    int id() const { return id_; }
    const std::string& name() const { return name_; }
    int part() const { return part_.value; }

private:
    const int id_;
    std::string name_;
    Part part_;
};

class NonCopyable {
public:
    NonCopyable() = default;
    // =delete 明确禁止拷贝；误用时编译器直接报错，而不是留下含糊行为。
    NonCopyable(const NonCopyable&) = delete;
};

} // namespace lesson04

void day04(std::ostream& out)
{
    heading(out, "默认/有参/拷贝构造和初始化列表");

    // 依次演示默认构造、有参构造，以及从已有对象创建副本。
    const lesson04::Record empty;
    const lesson04::Record original(7, "构造列表", 3);
    const lesson04::Record copy(original);
    const lesson04::NonCopyable non_copyable;
    require(empty.id() == 0 && empty.name() == "未命名", "默认构造错误");
    require(original.id() == 7 && original.part() == 3, "有参构造错误");
    require(copy.name() == original.name(), "拷贝构造错误");
    // static_assert 在编译期验证类型性质；require 则在程序运行到那里时检查值。
    static_assert(!std::is_copy_constructible<lesson04::NonCopyable>::value,
                  "delete 应禁用拷贝构造");
    (void)non_copyable;

    out << "默认对象：" << empty.name() << "；有参对象："
        << original.id() << "/" << original.name()
        << "；拷贝对象：" << copy.name() << '\n';
    out << "const 成员和对象成员用初始化列表初始化。\n";
    out << "=default 保留编译器生成的默认构造；=delete 明确禁止拷贝。\n";

    // TODO：给 Record 增加 const bool active，并在每个构造函数的初始化列表中设置它。
    // TODO：把 NonCopyable 的拷贝赋值也 =delete，再用 is_copy_assignable 做编译期验证。
    // TODO：调换初始化列表书写顺序但不改成员声明，观察编译器提示和实际初始化顺序。
}

} // namespace note_demos
