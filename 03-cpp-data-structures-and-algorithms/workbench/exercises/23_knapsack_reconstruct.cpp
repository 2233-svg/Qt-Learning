#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <algorithm>
#include <string>
#include <vector>

int main()
{
    const std::vector<int> weights{2, 3, 4, 5};
    const std::vector<int> values{3, 4, 5, 8};
    constexpr int capacity = 10;
    std::vector<std::vector<int>> best(weights.size() + 1,
                                       std::vector<int>(capacity + 1, 0));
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
            trace::matrix(best, item, room, "比较选与不选当前物品");
        }
    }

    std::vector<int> chosen;
    std::vector<std::pair<int, int>> path;
    int room = capacity;
    for (int item = static_cast<int>(weights.size()); item > 0; --item) {
        path.emplace_back(item, room);
        if (best[static_cast<std::size_t>(item)][static_cast<std::size_t>(room)]
            == best[static_cast<std::size_t>(item - 1)][static_cast<std::size_t>(room)])
            continue;
        chosen.push_back(item - 1);
        room -= weights[static_cast<std::size_t>(item - 1)];
    }
    std::reverse(chosen.begin(), chosen.end());

    std::string items;
    for (int item : chosen) {
        if (!items.empty())
            items += ", ";
        items += std::to_string(item);
    }
    trace::matrix(best, 0, room, "最大总价值=" + std::to_string(best.back().back()),
                  path, "选中物品索引：" + items);
}
