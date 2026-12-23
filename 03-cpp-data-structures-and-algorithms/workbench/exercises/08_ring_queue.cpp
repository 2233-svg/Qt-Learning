#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <vector>

int main()
{
    std::vector<int> slots(5, -1);
    int head = 0;
    int size = 0;
    trace::ringQueue(slots, head, size, -1, "环形队列初始为空");

    auto push = [&](int value) {
        if (size == static_cast<int>(slots.size())) {
            trace::ringQueue(slots, head, size, -1, "队列已满，不能入队");
            return;
        }
        const int index = (head + size) % static_cast<int>(slots.size());
        slots[static_cast<std::size_t>(index)] = value;
        ++size;
        trace::ringQueue(slots, head, size, index,
                         "入队 " + std::to_string(value));
    };
    auto pop = [&] {
        if (size == 0) {
            trace::ringQueue(slots, head, size, -1, "队列为空，不能出队");
            return;
        }
        const int value = slots[static_cast<std::size_t>(head)];
        slots[static_cast<std::size_t>(head)] = -1;
        const int removed = head;
        head = (head + 1) % static_cast<int>(slots.size());
        --size;
        trace::ringQueue(slots, head, size, removed,
                         "出队 " + std::to_string(value));
    };

    push(10);
    push(20);
    push(30);
    pop();
    push(40);
    push(50);
    push(60);
    pop();
    push(70); // 此处会回到数组开头，体现环形复用。
    trace::ringQueue(slots, head, size, -1, "环形队列示例完成");
}
