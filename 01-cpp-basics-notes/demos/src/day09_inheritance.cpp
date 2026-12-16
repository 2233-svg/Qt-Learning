#include <iostream>

namespace {
class Base {
public:
    int a = 1;
protected:
    int b = 2;
private:
    int c = 3;
};

class PublicChild : public Base {
public:
    int read() { return b; } // 子类可访问 protected，不能访问 c。
};
class ProtectedChild : protected Base {
public:
    int read() { return a; }
};
class PrivateChild : private Base {
public:
    int read() { return a; }
};

// 普通菱形：Both 内有两份 Root。
struct Root { int value = 0; };
struct Left : Root {};
struct Right : Root {};
struct Both : Left, Right {};

// 虚继承：VBoth 内只保留一份 Root。
struct VLeft : virtual Root {};
struct VRight : virtual Root {};
struct VBoth : VLeft, VRight {};
}

void day09()
{
    // 1. public 保持访问级别；protected/private 继承会收紧对外访问权限。
    PublicChild child;
    std::cout << child.a << ' ' << child.read() << '\n'; // 1 2
    ProtectedChild protected_child;
    PrivateChild private_child;
    std::cout << protected_child.read() << ' ' << private_child.read() << '\n'; // 1 1
    // child.b = 0;           // 外部不能访问 protected。
    // protected_child.a = 0; // public 成员经 protected 继承后成为 protected。
    // private_child.a = 0;   // public 成员经 private 继承后成为 private。
    // struct 默认 public；class 默认 private（成员和继承都是如此）。
    // TODO：在 PublicChild::read 中尝试访问 c，观察报错后恢复。

    // 2. 普通多继承的菱形有两份数据。
    Both normal;
    normal.Left::value = 1;
    normal.Right::value = 2;
    std::cout << normal.Left::value << ' ' << normal.Right::value << '\n'; // 1 2
    // normal.value = 3; // 编译错误：不知道选哪一份。

    // 3. 加上 virtual 后，两条路径操作同一份数据。
    VBoth shared;
    shared.VLeft::value = 7;
    std::cout << shared.VRight::value << '\n'; // 7
    shared.value = 9; // 无二义性。
    std::cout << shared.VLeft::value << '\n'; // 9
    // TODO：去掉 VLeft/VRight 的 virtual，观察 shared.value 的编译错误。
    // TODO：给 Root 增加构造输出，比较 Both 和 VBoth 各构造几份 Root。
    // 虚基类由最派生类负责初始化。
}

#ifndef CPP_NOTES_COMBINED
int main() { day09(); }
#endif
