// 学习目标：显式用大端编码长度，不直接传 C++ 对象布局。
// 动手实验：将 length 改成 258，对照每个字节和读回值。
// 运行前预测：258 的两个非零字节在哪些位置？
// 验收：默认 5 编码为 0、0、0、5；258 编码为 0、0、1、2。

#include "lesson_trace.hpp"

#include <array>
#include <cstdint>
int main(){
    const std::uint32_t length=5;
    std::array<unsigned char,4> header{};
    for(int i=0;i<4;++i){
        header[i]=static_cast<unsigned char>(length>>(24-i*8));
        lesson::step("写入大端头",{{"偏移",lesson::number(i)},{"字节",lesson::number(header[i])}});
    }
    std::uint32_t decoded=0;
    for(auto byte:header)decoded=(decoded<<8)|byte;
    lesson::step("解码",{{"长度",lesson::number(decoded)}});
}
