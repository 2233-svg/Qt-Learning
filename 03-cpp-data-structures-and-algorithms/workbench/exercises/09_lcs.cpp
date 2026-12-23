#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <algorithm>
#include <string>
#include <vector>

int main()
{
    const std::string first = "ABCBDAB";
    const std::string second = "BDCABA";
    std::vector<std::vector<int>> dp(first.size() + 1,
                                     std::vector<int>(second.size() + 1, 0));
    trace::matrix(dp, -1, -1, "dp[i][j] 表示两个前缀的最长公共子序列长度");

    for (int row = 1; row <= static_cast<int>(first.size()); ++row) {
        for (int column = 1; column <= static_cast<int>(second.size()); ++column) {
            if (first[static_cast<std::size_t>(row - 1)]
                == second[static_cast<std::size_t>(column - 1)]) {
                dp[static_cast<std::size_t>(row)][static_cast<std::size_t>(column)]
                    = dp[static_cast<std::size_t>(row - 1)][static_cast<std::size_t>(column - 1)] + 1;
            } else {
                dp[static_cast<std::size_t>(row)][static_cast<std::size_t>(column)]
                    = std::max(dp[static_cast<std::size_t>(row - 1)][static_cast<std::size_t>(column)],
                               dp[static_cast<std::size_t>(row)][static_cast<std::size_t>(column - 1)]);
            }
            trace::matrix(dp, row, column,
                          std::string("处理字符 ") + first[static_cast<std::size_t>(row - 1)]
                              + " 与 " + second[static_cast<std::size_t>(column - 1)]);
        }
    }

    trace::matrix(dp, static_cast<int>(first.size()), static_cast<int>(second.size()),
                  "最长公共子序列长度为 "
                      + std::to_string(dp.back().back()));
}
