// 学习目标：通过设备状态模拟事件到达、处理和确认。
// 动手实验：将 acknowledge 改成 false，比较同一事件被处理几次。
// 运行前预测：处理函数执行过就等于硬件待处理位自动清除吗？
// 验收：默认一次处理；不确认则每轮都仍看到待处理。

#include "lesson_trace.hpp"

int main(){
    bool pending=true;const bool acknowledge=true;int handled=0;
    for(int turn=0;turn<3;++turn){
        if(pending){++handled;if(acknowledge)pending=false;}
        lesson::step("检查设备",{{"轮次",lesson::number(turn)},{"待处理",lesson::yes(pending)},
            {"处理次数",lesson::number(handled)}});
    }
}
