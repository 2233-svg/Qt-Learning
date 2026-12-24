#include "lesson_trace.hpp"

int main()
{
    const int minimum = 4;
    for (const int size : {0, 3, 4, 8})
        lesson::step("检查长度", {{"收到字节", lesson::number(size)}, {"允许读取", lesson::yes(size >= minimum)}});
}
