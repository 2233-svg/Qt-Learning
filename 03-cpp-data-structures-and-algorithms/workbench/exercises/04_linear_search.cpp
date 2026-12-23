#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <vector>

int main()
{
    const std::vector<int> values{12, 4, 9, 5, 18, 7};
    const int target = @NODE_VALUE@;
    int foundIndex = -1;
    trace::array(values, -1, -1, "从第一个元素开始顺序查找");

    for (int index = 0; index < static_cast<int>(values.size()); ++index) {
        trace::array(values, index, -1,
                     "比较 values[" + std::to_string(index) + "] 与目标值");
        if (values[static_cast<std::size_t>(index)] == target) {
            foundIndex = index;
            trace::array(values, index, -1, "找到目标，停止查找");
            break;
        }
    }

    if (foundIndex < 0)
        trace::array(values, -1, -1, "遍历结束，没有找到目标值");
}
