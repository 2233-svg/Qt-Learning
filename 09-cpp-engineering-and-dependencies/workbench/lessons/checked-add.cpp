// 学习目标：调用原库的 checked_add，检查成功标志后才使用输出。
// 动手实验：将 left 改成 20，再比较结果是否有效。
// 运行前预测：输出参数还保留旧值时，能代表本次调用结果吗？
// 验收：默认最大 int64 加 1 失败；20 加 1 返回 21。

#include "lesson_trace.hpp"

#include "practice/math.hpp"
#include <limits>
int main(){
    const auto left=std::numeric_limits<std::int64_t>::max();
    std::int64_t result=99;
    const bool ok=practice::checked_add(left,1,result);
    lesson::step("检查返回状态",{{"成功",lesson::yes(ok)},
        {"输出参数",lesson::number(result)},{"可以使用结果",lesson::yes(ok)}});
}
