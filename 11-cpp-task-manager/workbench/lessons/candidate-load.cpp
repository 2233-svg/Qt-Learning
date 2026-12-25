// 学习目标：先读入候选集合，拒绝重复 ID 后再一次提交。
// 动手实验：把第二个 ID 改成 2，观察当前集合是否更新。
// 运行前预测：第一条合法就立刻改正式列表，会留下什么半成品？
// 验收：默认重复 ID 导致拒绝，正式集合仍只有原来的 ID 9。

#include "lesson_trace.hpp"

#include <set>
int main(){
    std::vector<int> current{9},candidate{1,1};std::set<int> seen;
    bool valid=true;
    for(int id:candidate)if(id<=0 || !seen.insert(id).second)valid=false;
    if(valid)current=candidate;
    lesson::step("校验后提交",{{"合法",lesson::yes(valid)},{"记录数",lesson::number(current.size())},
        {"第一个 ID",lesson::number(current.front())}});
}
