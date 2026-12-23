#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <algorithm>
#include <functional>
#include <string>
#include <vector>

int main()
{
    const std::vector<int> coins{1, 3, 4};
    constexpr int amount = 6;
    std::vector<int> minimum(amount + 1, amount + 1);
    std::vector<int> previousCoin(amount + 1, -1);
    minimum[0] = 0;
    trace::array(minimum, 0, -1, "minimum[x] 表示凑出金额 x 的最少硬币数");

    for (int current = 1; current <= amount; ++current) {
        for (int coin : coins) {
            if (coin > current)
                continue;
            const int candidate = minimum[static_cast<std::size_t>(current - coin)] + 1;
            if (candidate < minimum[static_cast<std::size_t>(current)]) {
                minimum[static_cast<std::size_t>(current)] = candidate;
                previousCoin[static_cast<std::size_t>(current)] = coin;
            }
            trace::array(minimum, current, coin,
                         "尝试使用面值 " + std::to_string(coin));
        }
    }

    int greedyAmount = amount;
    int greedyCount = 0;
    std::vector<int> descending = coins;
    std::sort(descending.begin(), descending.end(), std::greater<>());
    for (int coin : descending) {
        greedyCount += greedyAmount / coin;
        greedyAmount %= coin;
    }
    std::vector<int> optimalCoins;
    for (int remaining = amount; remaining > 0;
         remaining -= previousCoin[static_cast<std::size_t>(remaining)])
        optimalCoins.push_back(previousCoin[static_cast<std::size_t>(remaining)]);
    std::string optimalPlan;
    for (int coin : optimalCoins) {
        if (!optimalPlan.empty())
            optimalPlan += "+";
        optimalPlan += std::to_string(coin);
    }

    trace::array(minimum, amount, -1,
                 "金额 6：贪心用 " + std::to_string(greedyCount)
                     + " 枚，DP 最优用 "
                     + std::to_string(minimum[static_cast<std::size_t>(amount)])
                     + " 枚（" + optimalPlan + "）；3+3 少于 4+1+1");
}
