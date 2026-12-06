#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>
#include <utility>

namespace note_demos {

namespace lesson06 {

struct Lifetime {
    int id;
    std::ostream& out;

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

    {
        lesson06::Lifetime first(1, out);
        (void)lesson06::Lifetime{2, out};
        out << "离开作用域时 first 仍然存活。\n";
    }

    const lesson06::Student high("小林", 92);
    const lesson06::Student low("小周", 75);
    require(lesson06::compare_score(high, low) > 0, "友元比较分数失败");
    const lesson06::Vault vault;
    const lesson06::Auditor auditor;
    require(auditor.inspect(vault) == 42, "友元类访问失败");
    out << high.name() << " 分数高于 " << low.name()
        << "；友元函数和友元类都能访问私有成员。\n";
}

} // namespace note_demos
