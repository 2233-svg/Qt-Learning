// 学习目标：实际调用原 A*，输出路径节点，并验证障碍改变结果。
// 动手实验：把第二行中间的点改成墙，比较路径是否存在。
// 运行前预测：返回空路径与起终点相同是什么区别？
// 验收：默认路径绕过上方墙；封死通道后无路径。

#include "lesson_trace.hpp"

#include "game/pathfinding.hpp"
int main(){
    const std::vector<std::string> grid{".#.","..."};
    const int columns = static_cast<int>(grid.front().size());
    const int start = 0, target = 2;
    const auto path=game::findPath(grid,start,target);
    lesson::step("路径结果", {{"节点数",lesson::number(path.size())},{"有路",lesson::yes(!path.empty())},
        {"地图 0", grid[0]}, {"地图 1", grid[1]}, {"起点",lesson::number(start)},{"终点",lesson::number(target)}});
    for(int cell:path)lesson::step("路径节点",{{"cell",lesson::number(cell)},
        {"x",lesson::number(cell%columns)},{"y",lesson::number(cell/columns)}});
}
