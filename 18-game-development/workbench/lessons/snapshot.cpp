// 学习目标：使用原 SnapshotBuffer 核对乱序拒绝、插值和断流保持。
// 动手实验：将 renderTick 改为 30，观察超过最后快照时的位置。
// 运行前预测：旧包后到会把位置拉回去吗？
// 验收：默认旧 tick 9 被拒绝；tick 15 的 x 为 5；tick 30 保持 x 为 10。

#include "lesson_trace.hpp"

#include "game/snapshot.hpp"
int main(){
    game::SnapshotBuffer buffer;buffer.receive({10,{0,0}});buffer.receive({20,{10,0}});
    const bool accepted=buffer.receive({9,{99,0}});const double renderTick=15;
    const auto position=buffer.sample(renderTick);
    lesson::step("快照采样",{{"接收旧包",lesson::yes(accepted)},{"快照数",lesson::number(buffer.size())},
        {"x",position?std::to_string(position->x):"无"}});
}
