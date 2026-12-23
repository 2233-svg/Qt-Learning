#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <utility>
#include <vector>

int main()
{
    std::vector<int> values{8, -2, 8, 0, 5, 1, -9};
    trace::array(values, -1, -1, "未排序数组");

    for (int index = 1; index < static_cast<int>(values.size()); ++index) {
        int current = index;
        while (current > 0) {
            trace::array(values, current - 1, current, "比较相邻的两个元素");
            if (values[static_cast<std::size_t>(current - 1)]
                <= values[static_cast<std::size_t>(current)])
                break;
            std::swap(values[static_cast<std::size_t>(current - 1)],
                      values[static_cast<std::size_t>(current)]);
            trace::array(values, current - 1, current, "逆序，交换元素");
            --current;
        }
        trace::array(values, -1, -1,
                     "第 " + std::to_string(index) + " 轮完成", index);
    }

    trace::array(values, -1, -1, "插入排序完成",
                 static_cast<int>(values.size()) - 1);
}
