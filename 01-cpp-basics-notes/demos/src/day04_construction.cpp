#include <iostream>

namespace {
struct Student {
    int age;
    Student() : age(0) {}          // 默认构造。
    Student(int n) : age(n) {}     // 有参构造，冒号后是初始化列表。
    Student(const Student& other) : age(other.age) {} // 拷贝构造。
};

struct Part {
    int value;
    explicit Part(int n) : value(n) {}
};

struct Record {
    const int id;
    Part part;
    // const 成员、无默认构造的对象成员，都要在初始化列表中初始化。
    Record(int n) : id(n), part(10) {}
};

struct NoCopy {
    NoCopy() = default; // 让编译器生成默认构造。
    NoCopy(const NoCopy&) = delete; // 禁止拷贝构造。
    NoCopy& operator=(const NoCopy&) = delete; // 禁止拷贝赋值。
};
}

void day04()
{
    Student a;
    Student b(18);
    Student c = b; // 创建新对象，调用拷贝构造。
    std::cout << a.age << ' ' << b.age << ' ' << c.age << '\n'; // 0 18 18

    Record record(7);
    std::cout << record.id << ' ' << record.part.value << '\n'; // 7 10
    // 初始化顺序由成员声明顺序决定：先 id，再 part。

    NoCopy first;
    (void)first;
    // NoCopy second = first; // 编译错误：拷贝构造已删除。
    // TODO：在三个 Student 构造函数内打印文字，观察各调用了哪个。
    // TODO：给 Student 增加 height，并在每个构造函数中初始化。
    // TODO：取消 NoCopy 拷贝那行的注释，读懂错误后恢复。
}

#ifndef CPP_NOTES_COMBINED
int main() { day04(); }
#endif
