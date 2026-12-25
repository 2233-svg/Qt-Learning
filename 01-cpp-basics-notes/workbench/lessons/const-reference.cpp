#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <string>

std::size_t length(const std::string& text)
{
    return text.size();
}

int main()
{
    const std::string name = "Qt";
    lesson::step("通过常引用读取", {{"name", name}, {"长度", lesson::number(length(name))}});
}
