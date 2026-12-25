// 学习目标：模拟有界队列的拒绝策略，记录接受与拒绝。
// 动手实验：将 capacity 改成 1，观察哪些任务未入队。
// 运行前预测：拒绝任务后，队列里的旧任务会被自动覆盖吗？
// 验收：默认容量 2，前两项入队，第三项拒绝。

#include "lesson_trace.hpp"

#include <queue>
int main(){
    std::queue<int> queue;const std::size_t capacity=2;
    for(int job:{1,2,3}){
        const bool accepted=queue.size()<capacity;if(accepted)queue.push(job);
        lesson::step("提交工作",{{"job",lesson::number(job)},{"接受",lesson::yes(accepted)},
            {"队列长度",lesson::number(queue.size())}});
    }
}
