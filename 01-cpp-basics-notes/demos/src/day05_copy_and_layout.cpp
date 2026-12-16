#include <iostream>

namespace {
struct Counter {
    int value = 0;
    Counter& set(int n)
    {
        this->value = n;    // this 指向当前对象，this->value 是它的成员。
        return *this;       // 返回当前对象，支持连续调用。
    }
};

// 只拥有一个 int，让深拷贝的核心动作一眼可见。
struct Number {
    int* data;
    Number(int n) : data(new int(n)) {}
    Number(const Number& other) : data(new int(*other.data)) {}
    Number& operator=(const Number& other)
    {
        *data = *other.data; // 复制数值，不复制地址；这里自赋值也安全。
        return *this;
    }
    ~Number() { delete data; }
};

struct Layout { char a; int b; };
}

void day05()
{
    Counter counter;
    counter.set(1).set(2);
    std::cout << counter.value << '\n'; // 2

    // 1. 复制指针是浅拷贝：两个指针指向同一个数。
    int value = 10;
    int* p = &value;
    int* q = p;
    *q = 99;
    std::cout << *p << ' ' << *q << '\n'; // 99 99

    // 2. 深拷贝：给副本分配自己的空间，修改副本不影响原对象。
    Number a(10);
    Number b = a; // 创建 b：拷贝构造。
    *b.data = 99;
    std::cout << *a.data << ' ' << *b.data << '\n'; // 10 99
    Number c(0);
    c = a; // c 已存在：拷贝赋值。
    *c.data = 20;
    std::cout << *a.data << ' ' << *c.data << '\n'; // 10 20
    // TODO：输出 a.data == b.data，预测结果。
    // TODO：执行 a = a，确认数值仍为 10。
    // 不要把 Number 改成只复制指针后运行：析构会重复 delete。

    // 3. 对齐可能插入填充字节，不要假定大小等于成员大小之和。
    std::cout << "members=" << sizeof(char) + sizeof(int)
              << ", object=" << sizeof(Layout) << '\n'; // 数值取决于平台。
    // TODO：给 Layout 增加一个 char，比较两种成员排列的 sizeof。
}

#ifndef CPP_NOTES_COMBINED
int main() { day05(); }
#endif
