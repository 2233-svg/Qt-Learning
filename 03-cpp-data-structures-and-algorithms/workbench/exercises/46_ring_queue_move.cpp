#include "ring_queue_exercise.hpp"

int main()
{
    ring_queue_exercise::RingQueue<std::unique_ptr<int>> queue(2);
    auto ticket = std::make_unique<int>(99);

    queue.push(std::move(ticket));
    trace::emitMessage(ticket ? "原指针仍持有值" : "入队后，原指针为空");
    trace::emitMessage("队头持有 " + std::to_string(*queue.front()));

    auto item = queue.pop();
    trace::emitMessage("出队获得 " + std::to_string(*item)
                       + "，剩余 " + std::to_string(queue.size()) + " 个元素");
}
