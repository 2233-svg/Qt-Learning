#include "lesson_trace.hpp"

int main()
{
    // 这里手工指定收到的块，用于单独观察应用层攒包。
    constexpr std::size_t frameLength = 4;
    std::string received;
    for (const std::string chunk : {"pi", "ng"}) {
        received += chunk;
        const bool ready = received.size() >= frameLength;
        lesson::step(ready ? "攒够一条消息" : "等待下一块", {{"本次字节", lesson::number(chunk.size())},
            {"缓冲区", received}, {"还缺字节", lesson::number(ready ? 0 : frameLength - received.size())},
            {"可交付内容", ready ? received.substr(0, frameLength) : "等待中"}});
    }
}
