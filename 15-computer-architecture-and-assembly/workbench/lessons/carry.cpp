// 学习目标：先用宽类型计算，再区分低八位结果和进位。
// 动手实验：把 a 改为 127、b 改为 1，对照进位与符号溢出。
// 运行前预测：无符号进位和有符号溢出是同一件事吗？
// 验收：255+1 的低八位为 0，进位为真，有符号溢出为假。

#include "lesson_trace.hpp"

#include <cstdint>
int main(){
    const unsigned a=255,b=1,sum=a+b,result=sum&255;
    const bool carry=sum>255;
    const bool overflow=((~(a^b)&(a^result))&128)!=0;
    lesson::step("八位 ALU",{{"低八位",lesson::number(result)},{"进位",lesson::yes(carry)},
        {"符号溢出",lesson::yes(overflow)}});
}
