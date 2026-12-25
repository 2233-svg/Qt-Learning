// 学习目标：提取所有完整行，并把半行留给下一次接收。
// 动手实验：将分块改为 p、ing\npong\n；比较交付的消息。
// 运行前预测：一次 recv 得到两条消息时，只处理一次够吗？
// 验收：先交付 ping，保留 po，随后交付 pong；分块方式不改变消息。

#include "lesson_trace.hpp"

int main(){
    std::string pending;
    for(const std::string chunk:{"ping\npo","ng\n"}){
        pending+=chunk;
        for(auto end=pending.find('\n');end!=std::string::npos;end=pending.find('\n')){
            const auto message=pending.substr(0,end);
            pending.erase(0,end+1);
            lesson::step("交付完整行",{{"消息",message},{"剩余缓冲",pending}});
        }
        lesson::step("等待下次接收",{{"剩余缓冲",pending}});
    }
}
