// 学习目标：用请求代数区分当前请求和已经过期的返回。
// 动手实验：将 incoming 改成 current，观察可见内容是否更新。
// 运行前预测：旧请求完成得更晚，它应该覆盖新结果吗？
// 验收：默认过期结果被忽略，切到当前代数后才更新。

#include "lesson_trace.hpp"

int main(){
    int current=2;const int incoming=1;std::string visible="新搜索结果";
    const bool accepted=incoming==current;
    if(accepted)visible="返回的数据";
    lesson::step("接收前检查代数",{{"当前代数",lesson::number(current)},
        {"返回代数",lesson::number(incoming)},{"接受",lesson::yes(accepted)},{"显示内容",visible}});
}
