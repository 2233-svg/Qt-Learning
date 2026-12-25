#include "ring_queue_exercise.hpp"

int main()
{
    ring_queue_exercise::RingQueue<int> queue(3);
    using ring_queue_exercise::show;

    try {
        (void)queue.front();
    } catch (const std::underflow_error&) {
        show(queue, "空队列无法读取队头");
    }

    for (int value : {10, 20, 30}) {
        queue.push(value);
        show(queue, "入队 " + std::to_string(value));
    }
    show(queue, "当前队头 " + std::to_string(queue.front()));
    try {
        queue.push(40);
    } catch (const std::overflow_error&) {
        show(queue, "满队列拒绝入队，槽位保持不变");
    }

    const int removed = queue.pop();
    show(queue, "出队 " + std::to_string(removed));
    queue.push(40);
    show(queue, "释放槽位后，40 绕回队列开头");
}
