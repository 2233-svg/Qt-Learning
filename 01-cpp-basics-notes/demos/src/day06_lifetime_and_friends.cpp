#include <iostream>

namespace {
struct Life {
    int id;
    Life(int n) : id(n) { std::cout << "construct " << id << '\n'; }
    ~Life() { std::cout << "destroy " << id << '\n'; }
};

class Box {
    int secret = 42;
    friend int read(const Box& box); // 允许这个普通函数访问 private。
    friend class Reader;            // 允许这个类的成员访问 private。
};

int read(const Box& box) { return box.secret; }

class Reader {
public:
    int read(const Box& box) const { return box.secret; }
};
}

void day06()
{
    // 1. 具名局部对象在作用域结束时析构，顺序与构造相反。
    {
        Life a(1);
        Life b(2);
    } // construct 1 -> construct 2 -> destroy 2 -> destroy 1

    // 2. 临时对象在这条语句结束时析构。
    Life{3};
    std::cout << "next line\n"; // destroy 3 出现在 next line 前面。
    // TODO：在上面的代码块中加入 Life{4};，先写出完整顺序再运行。
    // 对象自动析构是 RAII 的基础；拥有的资源应由析构函数释放（见 day05）。

    // 3. 友元函数和友元类都能读取私有成员。
    Box box;
    Reader reader;
    std::cout << read(box) << ' ' << reader.read(box) << '\n'; // 42 42
    // std::cout << box.secret; // 编译错误：普通外部代码不能访问。
    // TODO：去掉一个 friend，观察哪一处编译失败，再恢复。
}

#ifndef CPP_NOTES_COMBINED
int main() { day06(); }
#endif
