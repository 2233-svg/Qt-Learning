// 学习目标：区别恰好一帧接口和流式解码器接口。
// 动手实验：将 appendExtra 改成 false，观察同一帧能否解出。
// 运行前预测：忽略尾随字节会违背这个 decode 的哪项约定？
// 验收：默认附加字节被拒绝，原始一帧可以解码。

#include "lesson_trace.hpp"

#include "frame.hpp"
int main(){
    auto bytes=security::encode("ok");const bool appendExtra=true;
    if(appendExtra)bytes.push_back(0);
    const auto value=security::decode(bytes.data(),bytes.size());
    lesson::step("恰好一帧",{{"总字节",lesson::number(bytes.size())},{"接受",lesson::yes(bool(value))}});
}
