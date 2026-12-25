// 学习目标：使用 from_chars 并检查末尾与范围。
// 动手实验：加入 2x、0 和很大的数，查看拒绝分支。
// 运行前预测：从 2x 里读出 2，是否代表 ID 合法？
// 验收：默认 2 合法，2x、0 和 -1 均不合法。

#include "lesson_trace.hpp"

#include <charconv>
int main(){
    for(const std::string input:{"2","2x","0","-1"}){
        unsigned long long id=0;
        const auto [end,error]=std::from_chars(input.data(),input.data()+input.size(),id);
        const bool valid=error==std::errc{} && end==input.data()+input.size() && id>0;
        lesson::step("完整解析 ID",{{"输入",input},{"合法",lesson::yes(valid)}});
    }
}
