// 学习目标：用原 parse_score 的规则逐项探测边界和多余字符。
// 动手实验：在 cases 里加上 101 与 50x，运行后分类。
// 运行前预测：只解析到开头数字算成功吗？
// 验收：0、100 合法；空、-1、101、50x 均被拒绝。

#include "lesson_trace.hpp"

#include "practice/math.hpp"
int main(){
    for(const std::string input:{"","-1","0","100","101","50x"}){
        int value=77;const bool ok=practice::parse_score(input,value);
        lesson::step("公共接口边界",{{"输入",input},{"成功",lesson::yes(ok)},
            {"有效结果",ok?lesson::number(value):"无"}});
    }
}
