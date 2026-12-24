#include "trace_api.hpp"
#include <vector>

int main()
{
    // 每次走 1 或 2 级。dp[i] 保存到达第 i 级的走法数。
    std::vector<int> dp(5, 0);
    dp[0] = 1; // 留在原地算一种走法，使递推可以从第 2 级开始。
    dp[1] = 1;
    trace::array(dp, 0, 1, "先填写两个已知状态");

    for (int step = 2; step < static_cast<int>(dp.size()); ++step) {
        dp[step] = dp[step - 1] + dp[step - 2];
        trace::array(dp, step, -1, "两种来源的走法相加，填到当前格");
    }
}
