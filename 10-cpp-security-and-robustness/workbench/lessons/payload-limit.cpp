// 学习目标：将巨大声明头交给原解码器，避免按不可信长度先分配。
// 动手实验：把 header 改成四个 0，再对照空消息。
// 运行前预测：四个头字节能要求程序分配四十亿字节吗？
// 验收：FF FF FF FF 被拒绝；全 0 是合法空载荷。

#include "lesson_trace.hpp"

#include "frame.hpp"
#include <array>
int main(){
    const std::array<std::uint8_t,4> header{255,255,255,255};
    const auto result=security::decode(header.data(),header.size());
    lesson::step("解码不可信头部",{{"允许上限",lesson::number(security::max_payload)},
        {"接受",lesson::yes(bool(result))}});
}
