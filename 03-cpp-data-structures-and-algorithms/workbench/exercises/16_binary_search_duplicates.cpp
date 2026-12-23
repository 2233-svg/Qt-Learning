#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <climits>
#include <string>
#include <vector>

int main()
{
    const std::vector<int> values{INT_MIN, -1, 2, 5, 5, 5, 7, INT_MAX};
    const std::vector<int> empty;
    trace::array(empty, -1, -1, "空数组边界：查找区间 [0, 0)，直接返回未找到");

    const int target = @NODE_VALUE@;
    auto bound = [&](const std::vector<int>& sorted, int key, bool upper) {
        std::size_t first = 0;
        std::size_t last = sorted.size();
        while (first < last) {
            const std::size_t middle = first + (last - first) / 2;
            trace::array(sorted, static_cast<int>(middle), -1,
                         "检查半开区间 [" + std::to_string(first) + ", "
                             + std::to_string(last) + ")");
            const bool moveRight = upper
                ? sorted[middle] <= key
                : sorted[middle] < key;
            if (moveRight)
                first = middle + 1;
            else
                last = middle;
        }
        return first;
    };

    const std::size_t first = bound(values, target, false);
    const std::size_t last = bound(values, target, true);
    std::string positions;
    for (std::size_t index = first; index < last; ++index) {
        if (!positions.empty())
            positions += ", ";
        positions += std::to_string(index);
        trace::array(values, static_cast<int>(index), -1,
                     "目标值在此位置重复出现");
    }
    trace::array(values, -1, -1,
                 first == last ? "没有找到目标值，插入位置为 " + std::to_string(first)
                               : "找到全部位置：" + positions);

    (void)bound(values, INT_MIN, false);
    (void)bound(values, INT_MAX, true);
}
