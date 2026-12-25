// 学习目标：调用原线段与圆碰撞，比较穿过目标和偏离目标。
// 动手实验：将 y 改成 3，观察命中状态。
// 运行前预测：子弹起点终点都不在圆内，是否可能仍穿过圆？
// 验收：默认从左到右穿过半径 1 的圆，命中；y 为 3 时未命中。

#include "lesson_trace.hpp"

#include "game/math.hpp"
int main(){
    const double y=0;const game::Vec2 from{-3,y},to{3,y},center{0,0};
    const double radius = 1;
    const bool hit=game::segmentHitsCircle(from,to,center,radius);
    lesson::step("连续碰撞检查", {{"命中",lesson::yes(hit)},{"路径 y",std::to_string(y)},
        {"起点 x", std::to_string(from.x)}, {"终点 x", std::to_string(to.x)},
        {"圆心 x", std::to_string(center.x)}, {"圆心 y", std::to_string(center.y)}, {"半径", std::to_string(radius)}});
}
