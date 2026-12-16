#include <iostream>

namespace {
int add(int a, int b = 10) { return a + b; }

// 同名函数，参数类型不同：重载。
const char* type(int) { return "int"; }
const char* type(double) { return "double"; }

void by_value(int n) { n = 99; (void)n; }
void by_reference(int& n) { n = 99; }

// 返回引用：返回仍然存活的调用者变量，不能返回局部变量的引用。
int& same(int& n) { return n; }
}

void day02()
{
    // 1. 默认参数只在省略实参时生效。
    std::cout << add(2) << ' ' << add(2, 3) << '\n'; // 12 5
    std::cout << type(2) << ' ' << type(2.5) << '\n'; // int double
    // TODO：增加 type(char) 重载，用 'A' 调用。

    // 2. 传值改副本，传引用改原变量。
    int n = 1;
    by_value(n);
    std::cout << n << '\n'; // 1
    by_reference(n);
    std::cout << n << '\n'; // 99

    int& alias = n; // alias 和 n 是同一个变量。
    alias = 5;
    same(n) = 6;
    const int& read_only = n;
    std::cout << n << ' ' << read_only << '\n'; // 6 6
    // TODO：写 swap(int& a, int& b)，交换两个变量并打印。
    // TODO：尝试 read_only = 0，观察编译错误后注释掉。

    // 3. 指针保存地址，* 访问指向的值；指针引用能修改指针本身。
    int other = 8;
    int* p = &n;
    int*& pointer_alias = p;
    pointer_alias = &other;
    std::cout << *p << '\n'; // 8
    int values[]{1, 2, 3};
    int (&array_alias)[3] = values; // 数组引用保留长度。
    array_alias[0] = 7;
    std::cout << values[0] << '\n'; // 7

    // 4. 局部变量自动销毁，new 创建的对象需要 delete。
    int local = 10;
    int* dynamic = new int(20);
    std::cout << local << ' ' << *dynamic << '\n'; // 10 20
    delete dynamic;
    dynamic = nullptr;
    // TODO：用 new int[3]{1, 2, 3} 创建数组，最后用 delete[] 释放。
}

#ifndef CPP_NOTES_COMBINED
int main() { day02(); }
#endif
