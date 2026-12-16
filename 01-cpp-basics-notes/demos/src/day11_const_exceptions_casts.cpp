#include <iostream>
#include <stdexcept>

namespace {
struct Score {
    int value = 80;
    mutable int reads = 0;
    int get() const
    {
        ++reads; // const 函数可以修改 mutable 成员。
        return value;
    }
};

struct Number {
    int value;
    explicit Number(int n) : value(n) {}
};

int divide(int a, int b)
{
    if (b == 0)
        throw std::invalid_argument("division by zero");
    return a / b;
}
}

void day11()
{
    // 1. const 对象只能调用 const 成员函数。
    const Score score;
    std::cout << score.get() << ' ' << score.get() << '\n'; // 80 80
    std::cout << score.reads << '\n'; // 2
    // score.value = 90; // 编译错误。
    // TODO：再调用一次 get()，预测 reads。

    // 2. explicit 禁止从 int 隐式转换成 Number。
    Number n(3);
    std::cout << n.value << '\n'; // 3
    // Number wrong = 3; // 编译错误。
    // TODO：去掉 explicit，对比上面这行能否编译，再恢复。

    // 3. static_cast 显式进行普通数值转换。
    std::cout << 5 / 2 << ' ' << static_cast<double>(5) / 2 << '\n'; // 2 2.5
    int value = 1;
    const int& view = value;
    const_cast<int&>(view) = 2; // 原对象不是 const，才可以这样写。
    std::cout << value << '\n'; // 2
    // 原对象若是 const，通过 const_cast 修改它会产生未定义行为。

    // 4. throw 跳出当前函数，由匹配的 catch 处理。
    std::cout << divide(6, 2) << '\n'; // 3
    try {
        std::cout << divide(6, 0) << '\n';
    } catch (const std::invalid_argument& error) {
        std::cout << error.what() << '\n'; // division by zero
    }
    // TODO：给 divide 增加第二组正常输入和一组除零输入。

    // dynamic_cast 的安全向下转换：基类必须是多态类型。
    struct Base { virtual ~Base() = default; };
    struct Child : Base {};
    Child child;
    Base* base = &child;
    std::cout << (dynamic_cast<Child*>(base) != nullptr) << '\n'; // 1
    // TODO：让 base 指向一个真正的 Base 对象，观察转换返回 nullptr。
}

#ifndef CPP_NOTES_COMBINED
int main() { day11(); }
#endif
