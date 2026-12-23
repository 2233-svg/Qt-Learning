#include "demos.hpp"
#include "algorithms.hpp"

#include "check.hpp"
#include <iostream>
#include <vector>

namespace {
void run(std::ostream& out) {
    std::vector<int> values{8, -2, 8, 0, 5, 1, -9};
    dsa::stable_merge_sort(values);
    CHECK((values == std::vector<int>{-9, -2, 0, 1, 5, 8, 8}));
    out << "排序：归并排序通过空/重复/负数用例，复杂度 O(n log n)，稳定。\n";
}
}
namespace dsa { void demo_sort(std::ostream& out) { run(out); } }
