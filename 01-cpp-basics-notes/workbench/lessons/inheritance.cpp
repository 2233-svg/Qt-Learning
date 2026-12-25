#include "lesson_trace.hpp"  // 把观察值送到右侧。

struct Base {
    Base() { lesson::step("构造 Base", {}); }
    ~Base() { lesson::step("析构 Base", {}); }
};

struct Member {
    Member() { lesson::step("构造 Member", {}); }
    ~Member() { lesson::step("析构 Member", {}); }
};

struct Derived : Base {
    Member member;
    Derived() { lesson::step("构造 Derived", {}); }
    ~Derived() { lesson::step("析构 Derived", {}); }
};

int main()
{
    Derived object;
}
