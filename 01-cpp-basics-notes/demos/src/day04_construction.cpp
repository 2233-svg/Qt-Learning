#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>
#include <type_traits>
#include <utility>

namespace note_demos {

namespace lesson04 {

struct Part {
    // explicit 让 Part 必须显式构造，避免 int 被悄悄转成 Part。
    explicit Part(int value) : value(value) {}
    int value;
};

class Record {
public:
    // 成员初始化列表按成员声明顺序初始化成员，const 成员必须在此处初始化。
    Record() : id_(0), name_("未命名"), part_(1) {}
    Record(int id, std::string name, int part)
        : id_(id), name_(std::move(name)), part_(part) {}
    // =default 请求编译器生成常规拷贝构造函数。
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
    // =delete 明确禁止拷贝；下面用编译期类型特征验证这一点。
    NonCopyable(const NonCopyable&) = delete;
};

} // namespace lesson04

void day04(std::ostream& out)
{
    heading(out, "默认/有参/拷贝构造和初始化列表");

    // 分别构造默认对象、有参对象和它的副本。
    const lesson04::Record empty;
    const lesson04::Record original(7, "构造列表", 3);
    const lesson04::Record copy(original);
    const lesson04::NonCopyable non_copyable;
    require(empty.id() == 0 && empty.name() == "未命名", "默认构造错误");
    require(original.id() == 7 && original.part() == 3, "有参构造错误");
    require(copy.name() == original.name(), "拷贝构造错误");
    // static_assert 在编译期验证 NonCopyable 确实不可拷贝。
    static_assert(!std::is_copy_constructible<lesson04::NonCopyable>::value,
                  "delete 应禁用拷贝构造");
    (void)non_copyable;

    out << "默认对象：" << empty.name() << "；有参对象："
        << original.id() << "/" << original.name()
        << "；拷贝对象：" << copy.name() << '\n';
    out << "const 成员和对象成员用初始化列表初始化。\n";
    out << "=default 保留编译器生成的默认构造；=delete 明确禁止拷贝。\n";
}

} // namespace note_demos
