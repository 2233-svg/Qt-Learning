// 学习目标：给线性查找统计实际比较次数，避免把耗时当成正确性。
// 动手实验：将 target 改成 1 或 9，对照比较次数。
// 运行前预测：没有找到目标为什么需要比较所有元素？
// 验收：默认找到 7 用 4 次比较；1 用 1 次，9 用 4 次但未命中。

#include "lesson_trace.hpp"

int main(){
    const std::vector<int> data{1,3,5,7};const int target=7;
    int comparisons=0,index=-1;
    for(std::size_t i=0;i<data.size();++i){++comparisons;if(data[i]==target){index=static_cast<int>(i);break;}}
    lesson::step("验证查找结果",{{"下标",lesson::number(index)},{"比较次数",lesson::number(comparisons)}});
}
