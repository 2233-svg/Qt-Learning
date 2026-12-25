#include "trace_api.hpp"

int main()
{
    std::vector<trace::Record> values{{3, "A"}, {1, "B"}, {3, "C"},
                                     {2, "D"}, {1, "E"}, {2, "F"}};
    int comparisons = 0;
    trace::records(values, -1, -1, comparisons, "先记录相同键的标签顺序");

    for (int index = 1; index < static_cast<int>(values.size()); ++index) {
        int position = index;
        while (position > 0) {
            ++comparisons;
            auto& current = values[position];
            auto& previous = values[position - 1];
            trace::records(values, position - 1, position, comparisons,
                           "比较相邻记录的键");
            if (current.key >= previous.key)
                break; // 键相等时停下，保持标签的先后顺序。

            std::swap(current, previous);
            --position;
            trace::records(values, position, position + 1, comparisons, "交换逆序记录");
        }
    }
    trace::records(values, -1, -1, comparisons, "排序完成，核对同键记录的次序");
}
