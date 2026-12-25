// 学习目标：用有界循环跟踪计数和累加，为原汇编分支建立对照。
// 动手实验：把 count 改成 0 或 4，先预测循环次数。
// 运行前预测：计数为 0 时应该先做一次累加吗？
// 验收：默认累加 3、2、1 得到 6；0 次循环保持 0。

#include "lesson_trace.hpp"

int main(){
    int count=3,sum=0;
    while(count>0){sum+=count;--count;lesson::step("循环体",{{"剩余",lesson::number(count)},{"sum",lesson::number(sum)}});}
    lesson::step("退出条件",{{"count",lesson::number(count)},{"sum",lesson::number(sum)}});
}
