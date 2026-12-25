// 学习目标：对原解码器依次传入不同前缀，直到完整输入。
// 动手实验：将 payload 改成更长文本，对照首次被接受的位置。
// 运行前预测：只有长度头而没有正文能算完整吗？
// 验收：只有传入全部 7 字节才解出 abc。

#include "lesson_trace.hpp"

#include "frame.hpp"
int main(){
    const auto bytes=security::encode("abc");
    for(std::size_t size=0;size<=bytes.size();++size){
        const auto decoded=security::decode(bytes.data(),size);
        lesson::step("前缀长度实验",{{"传入字节",lesson::number(size)},
            {"接受",lesson::yes(decoded.has_value())},{"正文",decoded.value_or("")}});
    }
}
