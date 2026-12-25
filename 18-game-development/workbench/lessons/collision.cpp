// 学习目标：调用原线段与圆碰撞，比较穿过目标和偏离目标。
// 动手实验：将 y 改成 3，观察命中状态。
// 运行前预测：子弹起点终点都不在圆内，是否可能仍穿过圆？
// 验收：默认从左到右穿过半径 1 的圆，命中；y 为 3 时未命中。

#include "lesson_trace.hpp"

#include "game/math.hpp"
int main(){
    const double y=0;const game::Vec2 from{-3,y},to{3,y},center{0,0};
    const bool hit=game::segmentHitsCircle(from,to,center,1);
    lesson::step("连续碰撞检查",{{"命中",lesson::yes(hit)},{"路径 y",std::to_string(y)}});
    lesson::plot("运动路径与目标中心",{{from.x,from.y},{center.x,center.y},{to.x,to.y}});
}
