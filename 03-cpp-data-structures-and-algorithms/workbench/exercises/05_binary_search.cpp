#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <vector>

int main()
{
    const std::vector<int> values{2, 5, 8, 12, 16, 23, 38, 56};
    const int target = @NODE_VALUE@;
    int left = 0;
    int right = static_cast<int>(values.size()) - 1;
    trace::array(values, left, right, "在有序区间中查找目标值");

    while (left <= right) {
        const int middle = left + (right - left) / 2;
        trace::array(values, middle, -1,
                     "检查中间位置 " + std::to_string(middle));
        if (values[static_cast<std::size_t>(middle)] == target) {
            trace::array(values, middle, -1, "找到目标值，搜索结束");
            return 0;
        }
        if (values[static_cast<std::size_t>(middle)] < target) {
            left = middle + 1;
            trace::array(values, left, right, "目标更大，舍弃左半区间");
        } else {
            right = middle - 1;
            trace::array(values, left, right, "目标更小，舍弃右半区间");
        }
    }

    trace::array(values, -1, -1, "区间为空，没有找到目标值");
}
