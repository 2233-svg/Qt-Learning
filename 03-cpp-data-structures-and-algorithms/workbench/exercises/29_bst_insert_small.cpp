#include "trace_api.hpp"
#include <vector>

int main()
{
    // 每个节点按「值、左孩子下标、右孩子下标」初始化。
    std::vector<trace::TreeNode> nodes{{8, 1, 2}, {3}, {10}};
    const int root = 0;
    const int key = @NODE_VALUE@;
    int current = root;

    while (true) {
        auto& node = nodes[current];
        trace::tree(nodes, root, current, "比较输入值与当前节点");
        if (key == node.key) {
            trace::tree(nodes, root, current, "键已存在，保持原树");
            break;
        }

        int& child = key < node.key ? node.left : node.right;
        if (child >= 0) {
            current = child;
            continue;
        }

        // 先写孩子下标。push_back 可能让原引用失效，之后不再使用 child。
        const int inserted = static_cast<int>(nodes.size());
        child = inserted;
        nodes.push_back({key});
        trace::tree(nodes, root, inserted, "在空位置插入新节点");
        break;
    }
}
