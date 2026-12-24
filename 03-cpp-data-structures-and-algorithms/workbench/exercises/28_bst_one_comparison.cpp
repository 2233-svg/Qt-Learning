#include "trace_api.hpp"
#include <vector>

int main()
{
    std::vector<trace::TreeNode> nodes{{8}};
    const int root = 0;
    const int key = @NODE_VALUE@;
    trace::tree(nodes, root, root, "先把输入值和根节点比较");

    if (key == nodes[root].key) {
        trace::tree(nodes, root, root, "值相等，保持原树");
        return 0;
    }

    nodes.push_back({key});
    if (key < nodes[root].key)
        nodes[root].left = 1;
    else
        nodes[root].right = 1;
    trace::tree(nodes, root, 1, "较小的值放左边，较大的值放右边");
}
