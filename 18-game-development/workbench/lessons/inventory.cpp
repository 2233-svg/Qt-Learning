// 学习目标：使用原 Inventory 验证容量、余额和原子状态变更。
// 动手实验：将 price 改成 30，比较首次购买前后余额。
// 运行前预测：余额不足时能先扣钱再补回来吗？
// 验收：默认每个 5 元，最多买 3 个，余 5 元；第 4 个被拒绝。

#include "lesson_trace.hpp"

#include "game/combat.hpp"
int main(){
    game::Inventory bag;const int price=5;
    for(int attempt=1;attempt<=4;++attempt){
        const bool bought=bag.buyPotion(price);
        lesson::step("购买",{{"次数",lesson::number(attempt)},{"成功",lesson::yes(bought)},
            {"金币",lesson::number(bag.coins)},{"药水",lesson::number(bag.potions)}});
    }
}
