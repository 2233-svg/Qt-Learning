#include "lesson_trace.hpp"  // 把观察值送到右侧。

#include <string>

int main()
{
    std::string text = "Qt";
    lesson::step("拼接前", {{"文本", text}, {"长度", lesson::number(text.size())}});
    text += " Learning";
    lesson::step("拼接后", {{"文本", text}, {"长度", lesson::number(text.size())}});
}
