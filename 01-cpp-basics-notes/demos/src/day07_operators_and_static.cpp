#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <istream>
#include <ostream>
#include <sstream>

// 本节路线：运算符重载的函数含义 -> 前置/后置 ++ 区别 -> 静态成员共享状态。
namespace note_demos {

namespace lesson07 {

class Money {
public:
    // 每次构造/复制增加对象数，析构减少；live_count 是所有 Money 对象共享的数据。
    explicit Money(int cents) : cents_(cents) { ++live_count; }
    Money(const Money& other) : cents_(other.cents_) { ++live_count; }
    ~Money() { --live_count; }

    int cents() const { return cents_; }
    // operator+ 返回新对象，不修改左右两边的原金额。
    Money operator+(const Money& other) const { return Money(cents_ + other.cents_); }

    // 前置 ++ 按约定先修改再返回自身引用；返回引用避免复制并允许链式操作。
    Money& operator++()
    {
        ++cents_;
        return *this;
    }

    // 后置 ++ 的 int 是区分前置/后置形式的占位参数，不代表真实金额。
    // 后置版本先保存旧副本、再修改自身、最后返回旧值，因此会产生一次副本。
    Money operator++(int)
    {
        Money old(*this);
        ++cents_;
        return old;
    }

    static int live_objects() { return live_count; }

private:
    int cents_;
    // inline static 是 C++17 的类内静态数据成员定义；所有对象共享同一个计数。
    // 相比每个对象各有一份，它能统计全体存活对象；inline 允许定义留在类定义处。
    inline static int live_count = 0;

    // 输出/输入运算符通常写成非成员函数，左侧参数才能是 ostream/istream。
    // 这里声明为 friend 是为了访问私有 cents_；返回流引用可支持连续的 << 或 >>。
    friend std::ostream& operator<<(std::ostream& out, const Money& value);
    friend std::istream& operator>>(std::istream& in, Money& value);
};

std::ostream& operator<<(std::ostream& out, const Money& value)
{
    return out << value.cents_ << " 分";
}

std::istream& operator>>(std::istream& in, Money& value)
{
    return in >> value.cents_;
}

} // namespace lesson07

void day07(std::ostream& out)
{
    heading(out, "二元、前置/后置运算符和静态成员");

    // 静态成员属于类而非单个对象；该代码块结束后对象销毁，共享计数应回到 0。
    {
        lesson07::Money amount(100);
        lesson07::Money extra(50);
        const auto total = amount + extra;
        // 后置返回旧值；前置修改当前对象。istringstream 提供可重复的测试输入。
        // >> 从流解析整数并写入 Money，演示自定义输入运算符。
        const auto before = amount++;
        require(amount.cents() == 101 && before.cents() == 100, "后置 ++ 应返回旧值");
        ++amount;
        require(amount.cents() == 102 && total.cents() == 150, "运算符重载结果错误");
        std::istringstream input("725");
        lesson07::Money imported(0);
        input >> imported;
        require(imported.cents() == 725, "输入运算符重载失败");
        out << "相加=" << total << "；后置返回=" << before
            << "；当前金额=" << amount << "；输入金额=" << imported << '\n';
        out << "当前 Money 对象数（静态共享）=" << lesson07::Money::live_objects() << '\n';
    }
    require(lesson07::Money::live_objects() == 0, "对象析构后静态计数未归零");

    // TODO：实现 Money::operator-，检查 100 分减 25 分得到 75 分。
    // TODO：让输出格式改为“元.分”，并处理金额不足 10 分时补零。
    // TODO：在前置 ++ 中返回 Money（值）而非 Money&，观察语义/复制成本有何变化。
}

} // namespace note_demos
