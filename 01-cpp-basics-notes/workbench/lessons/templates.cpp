#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <string>

template<class T>
T larger(T a, T b)
{
    return a < b ? b : a;
}

int main()
{
    lesson::step("两个实例化", {{"int", lesson::number(larger(3, 7))},
        {"string", larger(std::string("zoo"), std::string("book"))}});
}
