// 学习目标：先判断状态，再修改会话；终态不能再次完成。
// 动手实验：把 completeTwice 改成 false，比较第二次转换。
// 运行前预测：已经完成的请求再次到达完成回调时怎么办？
// 验收：第一次 Pending→Sent 成功，第二次被拒绝。

#include "lesson_trace.hpp"

enum class State{pending,sent,failed};
bool complete(State& state){if(state!=State::pending)return false;state=State::sent;return true;}
int main(){
    State state=State::pending;const bool completeTwice=true;
    lesson::step("第一次完成",{{"接受",lesson::yes(complete(state))}});
    if(completeTwice)lesson::step("重复完成",{{"接受",lesson::yes(complete(state))}});
}
