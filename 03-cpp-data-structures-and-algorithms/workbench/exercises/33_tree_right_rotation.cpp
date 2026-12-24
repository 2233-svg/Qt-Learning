#include "trace_api.hpp"
#include <vector>

int main()
{
    std::vector<trace::TreeNode> nodes{{8, 1, -1}, {4, 2, 3}, {2}, {6}};
    int root = 0;
    trace::tree(nodes, root, root, "右旋前，根是 8");

    const int oldRoot = root;
    const int newRoot = nodes[oldRoot].left;
    nodes[oldRoot].left = nodes[newRoot].right; // 6 转到 8 的左边
    nodes[newRoot].right = oldRoot;            // 8 成为 4 的右孩子
    root = newRoot;

    trace::tree(nodes, root, root, "右旋后，根是 4");
}
