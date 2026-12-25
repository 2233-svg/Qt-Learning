// 学习目标：用 quoted 写出再解析一条记录，检查完整消费。
// 动手实验：将 title 改为含空格和引号的文本，再给 encoded 追加多余字段。
// 运行前预测：用空格直接分割标题会丢掉哪些内容？
// 验收：默认标题完整往返；追加多余字段后完整校验失败。

#include "lesson_trace.hpp"

#include <iomanip>
#include <sstream>
int main(){
    const std::string title="复习 \"RAII\"";
    std::ostringstream out;out<<1<<' '<<0<<' '<<std::quoted(title);
    std::string encoded=out.str();
    std::istringstream in(encoded);int id=0,done=0;std::string decoded;
    const bool parsed=bool(in>>id>>done>>std::quoted(decoded));in>>std::ws;
    lesson::step("记录往返",{{"存储文本",encoded},{"读回标题",decoded},
        {"完整合法",lesson::yes(parsed && in.eof() && id>0 && (done==0||done==1))}});
}
