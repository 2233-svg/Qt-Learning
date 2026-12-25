// 学习目标：沿构造顺序认识继承和组合。
// 动手实验：在 Derived 中再加一个 Member，比较构造与析构顺序。
// 运行前预测：派生类函数体运行时，基类是否已存在？
// 验收：构造 Base、Member、Derived；销毁顺序相反。

#include "lesson_trace.hpp"

struct Base { Base(){lesson::step("构造 Base",{});} ~Base(){lesson::step("析构 Base",{});} };
struct Member { Member(){lesson::step("构造 Member",{});} ~Member(){lesson::step("析构 Member",{});} };
struct Derived:Base {
    Member member;
    Derived(){lesson::step("构造 Derived",{});}
    ~Derived(){lesson::step("析构 Derived",{});}
};
int main(){Derived object;}
