// 学习目标：调用真实告警规则，对比历史长度与当前偏差。
// 动手实验：将 current 改成 10.2，再比较两次判断。
// 运行前预测：历史只有七个点时，大幅偏离会自动告警吗？
// 验收：七点不告警；补足八点后 11.0 相对 10.0 历史告警。

#include "lesson_trace.hpp"

#include "telemetry.h"
int main(){
    QVector<double> history(7,10.0);const double current=11.0;
    lesson::step("历史不足",{{"告警",lesson::yes(orbit::isAnomaly(history,current))}});
    history.append(10.0);
    lesson::step("历史足够",{{"告警",lesson::yes(orbit::isAnomaly(history,current))}});
}
