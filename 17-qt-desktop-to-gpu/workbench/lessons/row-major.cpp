// 学习目标：计算行优先和列优先两种访问的索引轨迹，先核对和相同。
// 动手实验：将 columns 从 3 改成 4，比较索引跨度。
// 运行前预测：列优先遍历会改变数学结果还是改变访存顺序？
// 验收：两种求和都是 21；索引顺序不同。真实耗时回原工程 Release 测量。

#include "lesson_trace.hpp"

int main(){
    const int rows=2,columns=3;std::vector<int> data(rows*columns);
    for(int i=0;i<rows*columns;++i)data[i]=i+1;
    int rowSum=0,columnSum=0;std::string rowOrder,columnOrder;
    for(int r=0;r<rows;++r)for(int c=0;c<columns;++c){int index=r*columns+c;rowSum+=data[index];rowOrder+=std::to_string(index)+" ";}
    for(int c=0;c<columns;++c)for(int r=0;r<rows;++r){int index=r*columns+c;columnSum+=data[index];columnOrder+=std::to_string(index)+" ";}
    lesson::step("两种访问",{{"行优先",rowOrder},{"列优先",columnOrder},{"同和",lesson::yes(rowSum==columnSum)},{"sum",lesson::number(rowSum)}});
}
