// 学习目标：构造三条微型指令，逐步记录 PC 与累加器。
// 动手实验：将第二个操作数从 2 改成 4，预测每步状态。
// 运行前预测：取指以后 PC 为什么要前进？
// 验收：执行装入 3、加 2、停机，累加器为 5。

#include "lesson_trace.hpp"

#include <array>
int main(){
    struct Instruction{int opcode;int operand;};
    const std::array<Instruction,3> program{{{1,3},{2,2},{0,0}}};int pc=0,acc=0;
    while(pc<static_cast<int>(program.size())){
        const int fetched=pc;const auto instruction=program[pc++];
        if(instruction.opcode==1)acc=instruction.operand;
        if(instruction.opcode==2)acc+=instruction.operand;
        const char* opcode = instruction.opcode == 1 ? "LOAD" : instruction.opcode == 2 ? "ADD" : "HALT";
        lesson::step("取指并执行", {{"本条 PC",lesson::number(fetched)},{"下一 PC",lesson::number(pc)},
            {"指令", opcode}, {"操作数", lesson::number(instruction.operand)}, {"ACC",lesson::number(acc)}});
        if(instruction.opcode==0)break;
    }
}
