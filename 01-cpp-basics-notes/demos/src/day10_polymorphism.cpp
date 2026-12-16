#include <iostream>

namespace {
struct Animal {
    virtual void speak() const = 0; // 纯虚函数：Animal 不能直接实例化。
    virtual ~Animal() { std::cout << "~Animal\n"; }
};

struct Dog final : Animal { // final：不能再派生。
    void speak() const override { std::cout << "woof\n"; }
    ~Dog() override { std::cout << "~Dog\n"; }
};

struct Cat : Animal {
    void speak() const override { std::cout << "meow\n"; }
};
}

void day10()
{
    // 基类指针指向不同对象，同一次 speak() 调用执行不同实现。
    {
        Dog dog;
        Cat cat;
        Animal* animal = &dog;
        animal->speak(); // woof
        animal = &cat;
        animal->speak(); // meow
    } // cat: ~Animal；dog: ~Dog -> ~Animal。

    // 基类析构为 virtual，delete 才会完整执行派生类析构。
    Animal* animal = new Dog;
    delete animal; // ~Dog -> ~Animal
    // 不要删除基类析构上的 virtual 后继续运行这种多态 delete。

    // TODO：增加 Cow，重写 speak() 输出 moo，再通过 Animal* 调用。
    // TODO：去掉 Dog::speak 的 const，观察 override 帮你发现签名不匹配。
    // 重载：同名但参数不同（见 day02）；重写：派生类实现基类虚函数。
    // virtual 的常见实现是虚表，但 C++ 标准没有规定固定内存布局。
}

#ifndef CPP_NOTES_COMBINED
int main() { day10(); }
#endif
