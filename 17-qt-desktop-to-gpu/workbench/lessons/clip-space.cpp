// 学习目标：用明确的 clip 坐标计算除以 w 后的坐标。
// 动手实验：将 w 从 2 改成 1 或 0，对照结果和拒绝路径。
// 运行前预测：平移前后的坐标能跳过 w 直接当屏幕坐标吗？
// 验收：默认 (1,1,2) 得到 (0.5,0.5)；w 为 0 不做除法。

#include "lesson_trace.hpp"

#include <cmath>
int main(){
    const double x=1,y=1;
    double w=2; // 保留为运行时输入，改成 0 时也能验证拒绝路径。
    const bool valid=std::isfinite(w)&&w!=0;
    lesson::step("透视除法",{{"可除",lesson::yes(valid)},
        {"NDC x",valid?std::to_string(x/w):"无"},{"NDC y",valid?std::to_string(y/w):"无"}});
}
