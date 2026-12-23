#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <vector>

int main()
{
    std::vector<trace::TreeNode> nodes;
    int root = -1;
    for (int key : {8, 3, 10, 1, 6, 14, 4, 7, 13, 5}) {
        const int inserted = static_cast<int>(nodes.size());
        nodes.push_back({key});
        if (root < 0) {
            root = inserted;
            continue;
        }
        int current = root;
        while (true) {
            const bool goLeft = key < nodes[static_cast<std::size_t>(current)].key;
            int& child = goLeft ? nodes[static_cast<std::size_t>(current)].left
                                : nodes[static_cast<std::size_t>(current)].right;
            if (child < 0) {
                child = inserted;
                break;
            }
            current = child;
        }
    }

    const int target = @NODE_VALUE@;
    int current = root;
    while (current >= 0) {
        const int key = nodes[static_cast<std::size_t>(current)].key;
        trace::tree(nodes, root, current,
                    "将查找值 " + std::to_string(target) + " 与节点比较");
        if (target == key) {
            trace::tree(nodes, root, current, "找到目标节点 " + std::to_string(target), true);
            return 0;
        }
        current = target < key ? nodes[static_cast<std::size_t>(current)].left
                               : nodes[static_cast<std::size_t>(current)].right;
    }

    trace::tree(nodes, root, -1, "目标不存在，搜索结束");
}
