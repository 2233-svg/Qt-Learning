#include "lesson_trace.hpp"
#include "game/math.hpp"

int main()
{
    game::Vec2 position{1, 2};
    const game::Vec2 move{3, -1};
    // 两帧使用同一坐标范围，所以移动前后的点可以直接比较。
    const std::array<double, 4> bounds{-6, 8, -6, 8};
    std::vector<std::pair<double, double>> path{{position.x, position.y}};
    lesson::plot("角色的起点", path, bounds);
    position = position + move;
    path.emplace_back(position.x, position.y);
    lesson::plot("角色的移动轨迹：亮点是新位置", path, bounds);
}
