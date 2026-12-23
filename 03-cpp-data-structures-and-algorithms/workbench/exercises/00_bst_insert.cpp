#include "trace_api.hpp"

#include <vector>

int main()
{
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
    trace::tree(nodes, root, -1, "初始二叉搜索树");

    const int key = @NODE_VALUE@;
    int current = root;
    while (true) {
        const int currentKey = nodes[static_cast<std::size_t>(current)].key;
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
