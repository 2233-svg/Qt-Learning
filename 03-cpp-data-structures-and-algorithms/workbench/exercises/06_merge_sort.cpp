#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <algorithm>
#include <vector>

int main()
{
    std::vector<int> values{8, -2, 8, 0, 5, 1, -9};
    std::vector<int> buffer(values.size());
    trace::array(values, -1, -1, "初始数组，开始自底向上归并");

    for (int width = 1; width < static_cast<int>(values.size()); width *= 2) {
        for (int first = 0; first < static_cast<int>(values.size()); first += 2 * width) {
            const int middle = std::min(first + width, static_cast<int>(values.size()));
            const int last = std::min(first + 2 * width, static_cast<int>(values.size()));
            int left = first;
            int right = middle;
            int output = first;

            while (left < middle && right < last) {
                trace::array(values, left, right, "比较两个有序子段的首元素");
                if (values[static_cast<std::size_t>(left)]
                    <= values[static_cast<std::size_t>(right)]) {
                    buffer[static_cast<std::size_t>(output++)] = values[static_cast<std::size_t>(left++)];
                } else {
                    buffer[static_cast<std::size_t>(output++)] = values[static_cast<std::size_t>(right++)];
                }
            }
            while (left < middle)
                buffer[static_cast<std::size_t>(output++)] = values[static_cast<std::size_t>(left++)];
            while (right < last)
                buffer[static_cast<std::size_t>(output++)] = values[static_cast<std::size_t>(right++)];

            for (int index = first; index < last; ++index)
                values[static_cast<std::size_t>(index)] = buffer[static_cast<std::size_t>(index)];
            trace::array(values, first, last - 1,
                         "合并完成，写回当前区间");
        }
    }

    trace::array(values, -1, -1, "归并排序完成", static_cast<int>(values.size()) - 1);
}
