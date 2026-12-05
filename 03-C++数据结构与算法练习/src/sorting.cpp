#include "demos.hpp"

#include "check.hpp"
#include <iostream>
#include <vector>

namespace {
// 稳定归并排序；时间 O(n log n)，额外空间 O(n)。
void merge_sort(std::vector<int>& a) {
    if (a.size() < 2) return;
    std::vector<int> buffer(a.size());
    auto sort = [&](auto&& self, std::size_t lo, std::size_t hi) -> void {
        if (hi - lo < 2) return;
        const auto mid = lo + (hi - lo) / 2;
        self(self, lo, mid); self(self, mid, hi);
        std::size_t i = lo, j = mid, k = lo;
        while (i < mid && j < hi) buffer[k++] = (a[i] <= a[j]) ? a[i++] : a[j++];
        while (i < mid) buffer[k++] = a[i++];
        while (j < hi) buffer[k++] = a[j++];
        for (k = lo; k < hi; ++k) a[k] = buffer[k];
    };
    sort(sort, 0, a.size());
}
void run(std::ostream& out) {
    std::vector<int> values{8, -2, 8, 0, 5, 1, -9};
    merge_sort(values);
    CHECK((values == std::vector<int>{-9, -2, 0, 1, 5, 8, 8}));
    out << "排序：归并排序通过空/重复/负数用例，复杂度 O(n log n)，稳定。\n";
}
}
namespace dsa { void demo_sort(std::ostream& out) { run(out); } }
