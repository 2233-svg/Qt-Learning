#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>
#include <utility>

namespace note_demos {

namespace lesson06 {

struct Lifetime {
    int id;
    std::ostream& out;

    // 构造和析构打印时机，用来观察对象生命周期。
    Lifetime(int id, std::ostream& out) : id(id), out(out)
    {
        out << "构造 Resource " << id << '\n';
    }
    ~Lifetime() { out << "析构 Resource " << id << '\n'; }
};

class Student {
public:
    Student(std::string name, int score) : name_(std::move(name)), score_(score) {}
    const std::string& name() const { return name_; }

private:
    std::string name_;
    int score_;

    // 友元函数不是成员函数，但被允许读取两个对象的私有分数。
    friend int compare_score(const Student& left, const Student& right);
};

int compare_score(const Student& left, const Student& right)
{
    return left.score_ - right.score_;
}

class Vault;

class Auditor {
public:
    int inspect(const Vault& vault) const;
};

class Vault {
private:
    int secret_ = 42;
    // 友元类的成员函数可以访问 Vault 的私有数据。
    friend class Auditor;
};

int Auditor::inspect(const Vault& vault) const
{
    return vault.secret_;
}

} // namespace lesson06

void day06(std::ostream& out)
{
    heading(out, "析构、对象生命周期、匿名临时对象和友元");

    // first 活到作用域结束；临时对象只活到当前完整表达式结束。
    {
        lesson06::Lifetime first(1, out);
        (void)lesson06::Lifetime{2, out};
        out << "离开作用域时 first 仍然存活。\n";
    }

    // 离开上面的代码块时，先析构临时对象，再析构 first。
    const lesson06::Student high("小林", 92);
    const lesson06::Student low("小周", 75);
    // 下方分别验证友元函数和友元类能够执行受限访问。
    require(lesson06::compare_score(high, low) > 0, "友元比较分数失败");
    const lesson06::Vault vault;
    const lesson06::Auditor auditor;
    require(auditor.inspect(vault) == 42, "友元类访问失败");
    out << high.name() << " 分数高于 " << low.name()
        << "；友元函数和友元类都能访问私有成员。\n";
}

} // namespace note_demos
