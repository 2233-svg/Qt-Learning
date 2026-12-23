#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <algorithm>
#include <vector>

int main()
{
    const std::vector<int> weights{2, 3, 4, 5};
    const std::vector<int> values{3, 4, 5, 8};
    constexpr int capacity = 10;
    std::vector<std::vector<int>> best(weights.size() + 1,
                                       std::vector<int>(capacity + 1, 0));
    trace::matrix(best, -1, -1, "行是物品前缀，列是背包容量");

    for (int item = 1; item <= static_cast<int>(weights.size()); ++item) {
        for (int room = 0; room <= capacity; ++room) {
            best[static_cast<std::size_t>(item)][static_cast<std::size_t>(room)]
                = best[static_cast<std::size_t>(item - 1)][static_cast<std::size_t>(room)];
            if (room >= weights[static_cast<std::size_t>(item - 1)]) {
                best[static_cast<std::size_t>(item)][static_cast<std::size_t>(room)]
                    = std::max(best[static_cast<std::size_t>(item)][static_cast<std::size_t>(room)],
                               best[static_cast<std::size_t>(item - 1)]
                                   [static_cast<std::size_t>(room - weights[static_cast<std::size_t>(item - 1)])]
                                   + values[static_cast<std::size_t>(item - 1)]);
            }
            trace::matrix(best, item, room,
                          "比较不选当前物品与选当前物品的价值");
        }
    }

    trace::matrix(best, static_cast<int>(weights.size()), capacity,
                  "容量 " + std::to_string(capacity) + " 的最大价值为 "
                      + std::to_string(best.back().back()));
}
