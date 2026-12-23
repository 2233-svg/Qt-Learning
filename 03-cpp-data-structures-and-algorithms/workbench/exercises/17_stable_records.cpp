#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <algorithm>
#include <functional>
#include <string>
#include <vector>

int main()
{
    struct Record { int key; std::string label; };
    const std::vector<std::vector<Record>> inputs{
        {{3, "A"}, {1, "B"}, {3, "C"}, {2, "D"}, {1, "E"}, {2, "F"}},
        {{1, "A"}, {1, "B"}, {2, "C"}, {2, "D"}, {3, "E"}},
        {{3, "A"}, {3, "B"}, {2, "C"}, {2, "D"}, {1, "E"}}
    };
    const std::vector<std::string> scenarios{"随机顺序", "已经有序", "逆序分组"};

    auto toTraceRecords = [](const std::vector<Record>& records) {
        std::vector<trace::Record> result;
        result.reserve(records.size());
        for (const Record& record : records)
            result.push_back({record.key, record.label});
        return result;
    };

    for (std::size_t scenario = 0; scenario < inputs.size(); ++scenario) {
        auto stableValues = inputs[scenario];
        std::vector<Record> buffer(stableValues.size());
        int stableComparisons = 0;
        auto less = [&](const Record& left, const Record& right) {
            ++stableComparisons;
            return left.key < right.key;
        };
        trace::records(toTraceRecords(stableValues), -1, -1, stableComparisons,
                       scenarios[scenario] + "：开始稳定归并排序");

        auto mergeSort = [&](auto&& self, std::size_t first, std::size_t last) -> void {
            if (last - first < 2)
                return;
            const std::size_t middle = first + (last - first) / 2;
            self(self, first, middle);
            self(self, middle, last);
            std::size_t left = first;
            std::size_t right = middle;
            std::size_t output = first;
            while (left < middle && right < last) {
                trace::records(toTraceRecords(stableValues), static_cast<int>(left),
                               static_cast<int>(right), stableComparisons,
                               "相同 key 时先取左侧记录，保持原次序");
                buffer[output++] = less(stableValues[right], stableValues[left])
                    ? stableValues[right++] : stableValues[left++];
            }
            while (left < middle)
                buffer[output++] = stableValues[left++];
            while (right < last)
                buffer[output++] = stableValues[right++];
            for (std::size_t index = first; index < last; ++index)
                stableValues[index] = buffer[index];
            trace::records(toTraceRecords(stableValues), -1, -1, stableComparisons,
                           "稳定归并写回当前区间");
        };
        mergeSort(mergeSort, 0, stableValues.size());

        auto standardValues = inputs[scenario];
        int standardComparisons = 0;
        std::sort(standardValues.begin(), standardValues.end(),
                  [&](const Record& left, const Record& right) {
                      ++standardComparisons;
                      return left.key < right.key;
                  });
        trace::records(toTraceRecords(stableValues), -1, -1, stableComparisons,
                       "稳定归并比较 " + std::to_string(stableComparisons)
                           + " 次；std::sort 比较 " + std::to_string(standardComparisons)
                           + " 次。相同 key 的标签顺序保持不变");
    }
}
