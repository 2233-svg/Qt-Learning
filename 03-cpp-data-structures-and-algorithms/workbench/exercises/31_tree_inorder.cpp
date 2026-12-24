#include "trace_api.hpp"
#include <string>
#include <vector>

void visitInOrder(const std::vector<trace::TreeNode>& nodes, int root, int current)
{
    if (current == -1)
        return;

    const auto& node = nodes[current];
    visitInOrder(nodes, root, node.left);
    trace::tree(nodes, root, current, "访问 " + std::to_string(node.key));
    visitInOrder(nodes, root, node.right);
}

int main()
{
    const std::vector<trace::TreeNode> nodes{{8, 1, 3}, {3, -1, 2}, {5}, {10}};
    const int root = 0;
    trace::tree(nodes, root, -1, "准备中序遍历");
    visitInOrder(nodes, root, root);
}
