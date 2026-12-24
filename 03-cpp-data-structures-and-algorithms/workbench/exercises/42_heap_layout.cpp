#include "trace_api.hpp"
#include <vector>

int main()
{
    const std::vector<int> values{2, 5, 7, 9};
    trace::heap(values, 0, "数组下标 0 是根节点");

    const int parent = 1;
    const int left = 2 * parent + 1;
    trace::heap(values, parent, "先定位下标 1 的父节点 5");
    trace::heap(values, left, "它的左孩子在下标 3，节点值为 9");
}
