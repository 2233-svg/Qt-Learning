// 学习目标：实际调用原 Fighter，检查连续操作的状态前置条件。
// 动手实验：把 elapsed 改成 0.1，比较第三次发射。
// 运行前预测：等待时间小于冷却时长，第三次能发射吗？
// 验收：默认第一次成功、立即再试失败，推进 0.2 秒后成功。

#include "lesson_trace.hpp"

#include "game/combat.hpp"
int main(){
    game::Fighter fighter;const double elapsed=0.2;
    const bool first=fighter.fire(),second=fighter.fire();fighter.tick(elapsed);const bool third=fighter.fire();
    lesson::step("冷却状态",{{"第一次",lesson::yes(first)},{"立即再试",lesson::yes(second)},
        {"等待后",lesson::yes(third)},{"冷却剩余",std::to_string(fighter.cooldown)}});
}
