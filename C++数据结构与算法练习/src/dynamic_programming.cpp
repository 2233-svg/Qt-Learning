#include "demos.hpp"

#include <algorithm>
#include "check.hpp"
#include <iostream>
#include <string>
#include <vector>

namespace {
std::size_t lcs_length(const std::string& a, const std::string& b) {
    std::vector<std::size_t> prev(b.size()+1), cur(b.size()+1);
    for (char x : a) {
        for (std::size_t j=1; j<=b.size(); ++j)
            cur[j] = x==b[j-1] ? prev[j-1]+1 : std::max(prev[j],cur[j-1]);
        std::swap(prev,cur); std::fill(cur.begin(),cur.end(),0);
    }
    return prev.back();
}
int knapsack_01(const std::vector<int>& weights, const std::vector<int>& values, int capacity) {
    std::vector<int> best(static_cast<std::size_t>(capacity+1));
    for (std::size_t i=0; i<weights.size(); ++i)
        for (int c=capacity; c>=weights[i]; --c)
            best[static_cast<std::size_t>(c)] = std::max(best[static_cast<std::size_t>(c)],
                best[static_cast<std::size_t>(c-weights[i])] + values[i]);
    return best[static_cast<std::size_t>(capacity)];
}
void run(std::ostream& out) {
    CHECK(lcs_length("ABCBDAB", "BDCABA") == 4);
    CHECK(knapsack_01({2,3,4,5}, {3,4,5,8}, 8) == 12);
    out << "动态规划：LCS 与 0/1 背包通过；背包容量倒序避免重复取同一物品。\n";
}
}
namespace dsa { void demo_dp(std::ostream& out) { run(out); } }
