#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <utility>
#include <vector>

int main()
{
    std::vector<int> values;
    auto push = [&](int value) {
        values.push_back(value);
        int child = static_cast<int>(values.size()) - 1;
        trace::heap(values, child, "新元素追加到数组末尾");
        while (child > 0) {
            const int parent = (child - 1) / 2;
            trace::heap(values, child, "比较子节点和父节点");
            if (values[static_cast<std::size_t>(parent)]
                <= values[static_cast<std::size_t>(child)])
                break;
            std::swap(values[static_cast<std::size_t>(parent)],
                      values[static_cast<std::size_t>(child)]);
            child = parent;
            trace::heap(values, child, "子节点上浮，恢复最小堆性质");
        }
    };
    auto pop = [&] {
        const int result = values.front();
        values.front() = values.back();
        values.pop_back();
        trace::heap(values, 0, "移除堆顶 " + std::to_string(result));
        int parent = 0;
        while (parent < static_cast<int>(values.size())) {
            const int left = parent * 2 + 1;
            const int right = left + 1;
            int smallest = parent;
            if (left < static_cast<int>(values.size())
                && values[static_cast<std::size_t>(left)]
                    < values[static_cast<std::size_t>(smallest)])
                smallest = left;
            if (right < static_cast<int>(values.size())
                && values[static_cast<std::size_t>(right)]
                    < values[static_cast<std::size_t>(smallest)])
                smallest = right;
            if (smallest == parent)
                break;
            std::swap(values[static_cast<std::size_t>(parent)],
                      values[static_cast<std::size_t>(smallest)]);
            parent = smallest;
            trace::heap(values, parent, "较小的子节点上浮，恢复堆序");
        }
    };

    for (int value : {7, 2, 9, 1, 5})
        push(value);
    while (!values.empty())
        pop();
    trace::heap(values, -1, "优先队列已清空");
}
