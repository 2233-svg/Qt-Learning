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
            trace::matrix(dp, row, column, "填表：求两个前缀的 LCS 长度");
        }
    }

    int row = static_cast<int>(first.size());
    int column = static_cast<int>(second.size());
    std::string reversed;
    std::vector<std::pair<int, int>> path;
    while (row > 0 && column > 0) {
        path.emplace_back(row, column);
        if (first[static_cast<std::size_t>(row - 1)]
            == second[static_cast<std::size_t>(column - 1)]) {
            reversed += first[static_cast<std::size_t>(row - 1)];
            --row;
            --column;
        } else if (dp[static_cast<std::size_t>(row - 1)][static_cast<std::size_t>(column)]
                   >= dp[static_cast<std::size_t>(row)][static_cast<std::size_t>(column - 1)]) {
            --row;
        } else {
            --column;
        }
        trace::matrix(dp, row, column, "沿最优决策回溯，恢复实际子序列", path);
    }

    std::reverse(reversed.begin(), reversed.end());
    trace::matrix(dp, row, column,
                  "LCS 长度=" + std::to_string(reversed.size()), path, "恢复结果：" + reversed);
}
