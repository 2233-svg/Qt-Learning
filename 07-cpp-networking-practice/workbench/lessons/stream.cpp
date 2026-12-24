#include "lesson_trace.hpp"

int main()
{
    std::string received;
    for (const std::string chunk : {"pi", "ng"}) {
        received += chunk;
        lesson::step("收到一块", {{"本次字节", lesson::number(chunk.size())},
            {"累计内容", received}, {"完整", lesson::yes(received.size() == 4)}});
    }
}
