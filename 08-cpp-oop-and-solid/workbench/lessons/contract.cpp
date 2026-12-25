// 学习目标：校验策略输出范围，再决定是否调用支付。
// 动手实验：将 amount 改成 -1、1001、900，分别验证。
// 运行前预测：实现了相同接口，是否就保证业务可替换？
// 验收：默认 1001 被拒绝，支付调用数为 0；900 时调用一次。

#include "lesson_trace.hpp"

int main(){
    const int original=1000,amount=1001;int paymentCalls=0;
    const bool valid=amount>0 && amount<=original;
    if(valid)++paymentCalls;
    lesson::step("先验证策略合约",{{"金额",lesson::number(amount)},
        {"满足合约",lesson::yes(valid)},{"支付调用数",lesson::number(paymentCalls)}});
}
