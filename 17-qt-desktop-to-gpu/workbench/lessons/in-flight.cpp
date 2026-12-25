// 学习目标：用状态模型解释提交、完成与复用顺序，之后到原 Vulkan 项目验证。
// 动手实验：将 completed 改成 true，比较是否允许复用。
// 运行前预测：CPU 提交结束就代表 GPU 已经用完资源吗？
// 验收：默认未完成时不能复用；收到完成条件后才允许。这里只演示状态，不执行 GPU 命令。

#include "lesson_trace.hpp"

int main(){
    bool inFlight=false;inFlight=true;
    lesson::step("提交后",{{"允许复用",lesson::yes(!inFlight)}});
    const bool completed=false;if(completed)inFlight=false;
    lesson::step("检查完成条件",{{"已完成",lesson::yes(completed)},{"允许复用",lesson::yes(!inFlight)}});
}
