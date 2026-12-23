#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <vector>

int main()
{
    // trace_api.hpp 提供工作台的可视化辅助接口。
    // TreeNode 表示一个树节点，left/right 保存子节点在 nodes 里的下标。
    std::vector<trace::TreeNode> nodes;
    int root = -1;
    for (int value : {8, 3, 10, 1, 6, 14, 4, 7, 13}) {
        const int inserted = static_cast<int>(nodes.size());
        nodes.push_back({value});
        if (root < 0) {
            root = inserted;
            continue;
        }
        int current = root;
        while (true) {
            const bool goLeft = value < nodes[static_cast<std::size_t>(current)].key;
            int& child = goLeft ? nodes[static_cast<std::size_t>(current)].left
                                : nodes[static_cast<std::size_t>(current)].right;
            if (child < 0) {
                child = inserted;
                break;
            }
            current = child;
        }
    }
    // 把当前树的快照发给工作台画布。root 是根节点下标，-1 表示暂时没有活动节点。
    trace::tree(nodes, root, -1, "初始二叉搜索树");

    const int key = @NODE_VALUE@;
    int current = root;
    while (true) {
        const int currentKey = nodes[static_cast<std::size_t>(current)].key;
        // current 是本轮正在比较的节点下标，画布会将它高亮显示。
        trace::tree(nodes, root, current,
                    "比较新值 " + std::to_string(key) + " 与当前节点");
        if (key == currentKey) {
            trace::tree(nodes, root, current, "发现重复值，保持原树");
            break;
        }

        const bool goLeft = key < currentKey;
        const int child = goLeft ? nodes[static_cast<std::size_t>(current)].left
                                 : nodes[static_cast<std::size_t>(current)].right;
        if (child >= 0) {
            current = child;
            continue;
        }

        const int inserted = static_cast<int>(nodes.size());
        if (goLeft)
            nodes[static_cast<std::size_t>(current)].left = inserted;
        else
            nodes[static_cast<std::size_t>(current)].right = inserted;
        nodes.push_back({key});
        trace::tree(nodes, root, inserted,
                    "将新节点放到 " + std::to_string(currentKey)
                        + (goLeft ? " 的左侧" : " 的右侧"));
        break;
    }
}
