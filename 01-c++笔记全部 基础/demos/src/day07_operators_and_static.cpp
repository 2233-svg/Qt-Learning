#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <istream>
#include <ostream>
#include <sstream>

namespace note_demos {

namespace lesson07 {

class Money {
public:
    explicit Money(int cents) : cents_(cents) { ++live_count; }
    Money(const Money& other) : cents_(other.cents_) { ++live_count; }
    ~Money() { --live_count; }

    int cents() const { return cents_; }
    Money operator+(const Money& other) const { return Money(cents_ + other.cents_); }

    Money& operator++()
    {
        ++cents_;
        return *this;
    }

    Money operator++(int)
    {
        Money old(*this);
        ++cents_;
        return old;
    }

    static int live_objects() { return live_count; }

private:
    int cents_;
    inline static int live_count = 0;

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

    {
        lesson07::Money amount(100);
        lesson07::Money extra(50);
        const auto total = amount + extra;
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
}

} // namespace note_demos
