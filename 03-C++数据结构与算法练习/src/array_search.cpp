#include "demos.hpp"

#include <algorithm>
#include "check.hpp"
#include <iostream>
#include <vector>

namespace {
// 返回第一个等于 key 的位置；找不到时返回 size。时间 O(n)，空间 O(1)。
std::size_t linear_search(const std::vector<int>& values, int key) {
    for (std::size_t i = 0; i < values.size(); ++i)
        if (values[i] == key) return i;
    return values.size();
}
// 前置条件：values 已按升序排列。时间 O(log n)，空间 O(1)。
std::size_t binary_search_index(const std::vector<int>& values, int key) {
    std::size_t first = 0, last = values.size(); // 半开区间 [first,last)
    while (first < last) {
        const auto mid = first + (last - first) / 2;
        if (values[mid] < key) first = mid + 1;
        else last = mid;
    }
    return first < values.size() && values[first] == key ? first : values.size();
}
void run(std::ostream& out) {
    const std::vector<int> data{2, 4, 4, 7, 9, 12};
    CHECK(linear_search(data, 7) == 3 && linear_search(data, 1) == data.size());
    CHECK(binary_search_index(data, 4) == 1); // lower_bound：重复值取第一个
    CHECK(binary_search_index(data, 8) == data.size());
    out << "数组与查找：线性查找 O(n)，二分查找 O(log n)；重复值返回首个位置。\n";
}
}
namespace dsa { void demo_array(std::ostream& out) { run(out); } }
