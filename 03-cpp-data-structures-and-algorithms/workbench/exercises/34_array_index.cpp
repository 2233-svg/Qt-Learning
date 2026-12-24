#include "trace_api.hpp"
#include <vector>

int main()
{
    std::vector<int> values{2, 5, 8};
    const int index = 1; // 下标从 0 开始，下标 1 是第二项。
    trace::array(values, index, -1, "定位要修改的元素");

    values[index] = 9;
    trace::array(values, index, -1, "修改指定位置");
}
