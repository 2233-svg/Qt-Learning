// 学习目标：调用原对象池，用 generation 拒绝释放后的旧句柄。
// 动手实验：将容量从 1 改成 2，观察仍然复用哪个空槽。
// 运行前预测：槽位下标一样，旧句柄可以访问新对象吗？
// 验收：默认复用同一槽位；旧句柄为空，新句柄读到 20。

#include "lesson_trace.hpp"

#include "game/pool.hpp"
int main(){
    game::Pool<int> pool(1);const auto first=pool.spawn(10);if(!first)return 1;
    const bool released=pool.release(*first);const auto second=pool.spawn(20);if(!second)return 2;
    lesson::step("槽位复用",{{"释放成功",lesson::yes(released)},{"同槽",lesson::yes(first->index==second->index)},
        {"旧句柄有效",lesson::yes(pool.get(*first)!=nullptr)},{"新值",lesson::number(*pool.get(*second))}});
}
