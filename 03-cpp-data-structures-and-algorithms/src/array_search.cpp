#include "demos.hpp"
#include "algorithms.hpp"

#include "check.hpp"
#include <iostream>
#include <vector>

namespace {
void run(std::ostream& out) {
    const std::vector<int> data{2, 4, 4, 7, 9, 12};
    CHECK(dsa::linear_search(data, 7) == 3 && dsa::linear_search(data, 1) == data.size());
    CHECK(dsa::binary_search_index(data, 4) == 1); // lower_bound：重复值取第一个
    CHECK(dsa::binary_search_index(data, 8) == data.size());
    out << "数组与查找：线性查找 O(n)，二分查找 O(log n)；重复值返回首个位置。\n";
}
}
namespace dsa { void demo_array(std::ostream& out) { run(out); } }
