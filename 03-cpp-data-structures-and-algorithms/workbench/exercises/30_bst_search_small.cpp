#include "trace_api.hpp"
#include <vector>

int main()
{
    const std::vector<trace::TreeNode> nodes{{8, 1, 3}, {3, -1, 2}, {5}, {10}};
    const int root = 0;
    const int target = @NODE_VALUE@;
    int current = root;

    while (current != -1) {
        const auto& node = nodes[current];
        trace::tree(nodes, root, current, "比较查找值与当前节点");
        if (target == node.key) {
            trace::tree(nodes, root, current, "找到目标节点", true);
            return 0;
        }
        current = target < node.key ? node.left : node.right;
    }
    trace::tree(nodes, root, -1, "走到空孩子，未找到");
}
