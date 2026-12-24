#include "trace_api.hpp"
#include <utility>
#include <vector>

int main()
{
    std::vector<int> values{7, 2};
    trace::array(values, 0, 1, "比较这一对元素");

    if (values[0] > values[1]) {
        std::swap(values[0], values[1]);
        trace::array(values, 0, 1, "顺序颠倒，交换");
    } else {
        trace::array(values, 0, 1, "已经有序，保持原样");
    }
}
