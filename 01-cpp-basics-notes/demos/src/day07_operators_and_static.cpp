#include <iostream>
#include <sstream>

namespace {
// 用一个整数展示运算符，不引入金额换算或对象计数。
struct Number {
    int value;

    Number operator+(const Number& other) const
    {
        return {value + other.value};
    }
    Number& operator++() // 前置：修改后返回自身。
    {
        ++value;
        return *this;
    }
    Number operator++(int) // 后置：int 仅用于区分签名，返回旧值。
    {
        Number old = *this;
        ++value;
        return old;
    }
};

std::ostream& operator<<(std::ostream& out, const Number& n)
{
    return out << n.value;
}
std::istream& operator>>(std::istream& in, Number& n)
{
    return in >> n.value;
}

// 单独展示 static，不把它混进运算符逻辑。
struct Counter {
    inline static int count = 0; // C++17：所有对象共用一份。
    static void add() { ++count; }
};
}

void day07()
{
    Number a{1};
    Number b{2};
    std::cout << a + b << '\n'; // 3，a 和 b 不变。
    std::cout << ++a << '\n';   // 2
    std::cout << a++ << '\n';   // 2，返回旧值。
    std::cout << a << '\n';     // 3

    std::istringstream input("8");
    input >> a;
    std::cout << a << '\n'; // 8

    Counter::count = 0;
    Counter first;
    Counter second;
    first.add();
    second.add();
    std::cout << Counter::count << '\n'; // 2，两个对象操作同一份 count。
    // TODO：实现 operator-，输出 Number{8} - Number{3}。
    // TODO：打印 a++ 之后的 a，比较 ++a 和 a++ 的返回值。
    // TODO：将 count 改成普通成员，观察为何不能再用 Counter::count 访问。
}

#ifndef CPP_NOTES_COMBINED
int main() { day07(); }
#endif
