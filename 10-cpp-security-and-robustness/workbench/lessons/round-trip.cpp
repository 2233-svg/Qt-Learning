// 学习目标：对空串、NUL 和普通文本验证 decode(encode(x)) 等于 x。
// 动手实验：在 inputs 中加入中文，核对按字节的长度。
// 运行前预测：含 NUL 的字符串能用 strlen 得到完整长度吗？
// 验收：三组输入都逐字节还原；中间 NUL 不截断正文。

#include "lesson_trace.hpp"

#include "frame.hpp"
int main(){
    const std::vector<std::string> inputs{"",std::string("a\0b",3),"hello"};
    for(const auto& input:inputs){
        const auto bytes=security::encode(input);const auto output=security::decode(bytes.data(),bytes.size());
        lesson::check(output && *output==input,"往返核对",{{"原字节数",lesson::number(input.size())},
            {"还原字节数",lesson::number(output?output->size():0)}});
        if(!output || *output!=input)return 1;
    }
}
