// 学习目标：按失败分类决定重试，并为尝试次数设置上限。
// 动手实验：把 succeedsOn 改成 4 或 1；观察尝试次数。
// 运行前预测：永久失败也一直重试会怎样？
// 验收：默认第二次成功；第 4 次才成功时预算耗尽，总共尝试 3 次。

#include "lesson_trace.hpp"

int main(){
    const int budget=3,succeedsOn=2;int attempts=0;bool success=false;
    while(attempts<budget){
        ++attempts;success=attempts==succeedsOn;
        lesson::step("一次尝试",{{"次数",lesson::number(attempts)},{"成功",lesson::yes(success)}});
        if(success)break;
        if(attempts<budget)lesson::step("计划退避，不实际等待",{{"毫秒",lesson::number(100*(1<<(attempts-1)))}});
    }
    lesson::step("结束",{{"成功",lesson::yes(success)},{"总尝试",lesson::number(attempts)}});
}
