// 学习目标：实际调用原 A*，输出路径节点，并验证障碍改变结果。
// 动手实验：把第二行中间的点改成墙，比较路径是否存在。
// 运行前预测：返回空路径与起终点相同是什么区别？
// 验收：默认路径绕过上方墙；封死通道后无路径。

#include "lesson_trace.hpp"

#include "game/pathfinding.hpp"
int main(){
    const std::vector<std::string> grid{".#.","..."};
    const auto path=game::findPath(grid,0,2);
    lesson::step("路径结果",{{"节点数",lesson::number(path.size())},{"有路",lesson::yes(!path.empty())}});
    for(int cell:path)lesson::step("路径节点",{{"cell",lesson::number(cell)},{"x",lesson::number(cell%3)},{"y",lesson::number(cell/3)}});
}
