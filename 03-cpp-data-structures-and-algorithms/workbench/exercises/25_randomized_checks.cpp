#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <algorithm>
#include <random>
#include <vector>

int main()
{
    std::mt19937 random(20261223);
    std::uniform_int_distribution<int> sizeDistribution(0, 12);
    std::uniform_int_distribution<int> valueDistribution(-20, 20);

    for (int test = 0; test < 40; ++test) {
        std::vector<int> actual(static_cast<std::size_t>(sizeDistribution(random)));
        for (int& value : actual)
            value = valueDistribution(random);
        std::vector<int> expected = actual;
        std::sort(expected.begin(), expected.end());

        // 这里的实现是可视化工作台用的归并逻辑，参考结果由 std::sort 产生。
        std::vector<int> buffer(actual.size());
        auto mergeSort = [&](auto&& self, std::size_t first, std::size_t last) -> void {
            if (last - first < 2)
                return;
            const std::size_t middle = first + (last - first) / 2;
            self(self, first, middle);
            self(self, middle, last);
            std::size_t left = first;
            std::size_t right = middle;
            std::size_t output = first;
            while (left < middle && right < last)
                buffer[output++] = actual[left] <= actual[right]
                    ? actual[left++] : actual[right++];
            while (left < middle)
                buffer[output++] = actual[left++];
            while (right < last)
                buffer[output++] = actual[right++];
            for (std::size_t index = first; index < last; ++index)
                actual[index] = buffer[index];
        };
        mergeSort(mergeSort, 0, actual.size());

        if (actual != expected) {
            trace::array(actual, -1, -1,
                         "随机对拍失败，固定种子可复现本次输入");
            return 1;
        }
        trace::array(actual, -1, -1,
                     "随机用例 " + std::to_string(test + 1)
                         + "/40 通过：与 std::sort 结果一致");
    }

    trace::array({}, -1, -1,
                 "40 个随机小输入全部通过。固定随机种子便于复现。已匹配 O(n log n)");
}
