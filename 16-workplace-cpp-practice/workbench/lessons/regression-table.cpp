// 学习目标：分别比较有缺陷函数和修复函数，不改期望来迁就结果。
// 动手实验：把 upper 从 10 改回 9，观察哪些用例失败。
// 运行前预测：只用 5 一个输入能证明边界修复吗？
// 验收：0、9、10 合法，11 非法；上界 9 时只有 10 用例暴露问题。

#include "lesson_trace.hpp"

int main(){
    const int upper=10;
    for(const auto [input,expected]:std::vector<std::pair<int,bool>>{{0,true},{9,true},{10,true},{11,false}}){
        const bool actual=input>=0 && input<=upper;
        lesson::check(actual==expected,"回归表",{{"输入",lesson::number(input)},
            {"期望",lesson::yes(expected)},{"实际",lesson::yes(actual)}});
    }
}
