#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>
#include <utility>

// 本节路线：观察构造/析构时机 -> 对比临时对象 -> 理解友元函数和友元类的访问权限。
namespace note_demos {

namespace lesson06 {

struct Lifetime {
    int id;
    std::ostream& out;

    // 引用成员 out 不拥有输出流，只借用调用者提供的流；引用必须在初始化列表绑定。
    // 构造/析构打印用于观察对象生命周期，生命周期就是对象从创建到销毁的时段。
    Lifetime(int id, std::ostream& out) : id(id), out(out)
    {
        out << "构造 Resource " << id << '\n';
    }
    ~Lifetime() { out << "析构 Resource " << id << '\n'; }
};

class Student {
public:
    // name 按值接收后 move 给成员，既可从左值复制，也可从临时 string 移动资源。
    Student(std::string name, int score) : name_(std::move(name)), score_(score) {}
    const std::string& name() const { return name_; }

private:
    std::string name_;
    int score_;

    // 友元函数不是 Student 的成员，但获准访问其私有 score_。
    // 友元适合少量紧密相关操作；大量使用会削弱封装。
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
    // 声明整个 Auditor 类为友元，因此它的成员函数可访问 Vault 私有数据。
    // friend 不具有传递性，也不自动授予 Vault 访问 Auditor 私有成员的权限。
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

    // first 是具名局部对象，活到右花括号；Lifetime{2, out} 是临时对象，表达式结束就销毁。
    // 这种自动按作用域销毁资源的机制是 RAII 的基础：资源生命周期跟对象生命周期绑定。
    {
        lesson06::Lifetime first(1, out);
        (void)lesson06::Lifetime{2, out};
        out << "离开作用域时 first 仍然存活。\n";
    }

    // 离开代码块时，临时对象已经销毁；随后 first 才在作用域结束时析构。
    const lesson06::Student high("小林", 92);
    const lesson06::Student low("小周", 75);
    // 下方分别验证友元函数和友元类能够执行受限访问。
    require(lesson06::compare_score(high, low) > 0, "友元比较分数失败");
    const lesson06::Vault vault;
    const lesson06::Auditor auditor;
    require(auditor.inspect(vault) == 42, "友元类访问失败");
    out << high.name() << " 分数高于 " << low.name()
        << "；友元函数和友元类都能访问私有成员。\n";

    // TODO：再创建一个 Lifetime 对象，预测并验证多个局部对象的析构顺序（后构造先析构）。
    // TODO：给 Student 增加只读 score()，比较有无 friend 时 compare_score 如何实现。
    // TODO：在 Vault 中增加第二个私有值，让 Auditor 返回两者之和。
}

} // namespace note_demos
