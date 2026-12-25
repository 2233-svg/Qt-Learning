// 学习目标：调用原 Arena，验证死亡后的终态不可继续推进。
// 动手实验：将 hp 改成 100，比较第一次与第二次 tick 的 elapsed。
// 运行前预测：显示失败以后继续 tick，会再次移动角色吗？
// 验收：默认第一次 tick 转为 lost，后续时间不再增加。

#include "lesson_trace.hpp"

#include "game/arena.hpp"
int main(){
    game::Arena arena;arena.fighter.hp=0;game::Input input;
    arena.tick(input,0.02);const double before=arena.elapsed;arena.tick(input,0.02);
    lesson::step("终局冻结",{{"已失败",lesson::yes(arena.state==game::RoundState::lost)},
        {"再次推进时间",std::to_string(arena.elapsed-before)}});
}
