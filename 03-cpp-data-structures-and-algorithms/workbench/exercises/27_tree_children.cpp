#include "trace_api.hpp"
#include <vector>

int main()
{
    std::vector<trace::TreeNode> nodes{{8}};
    const int root = 0;
    trace::tree(nodes, root, root, "先有根节点 8");

    nodes.push_back({3});
    nodes[root].left = 1; // 连接的是 nodes[1]，这个节点的值是 3。
    trace::tree(nodes, root, 1, "把 3 接到左边");

    nodes.push_back({10});
    nodes[root].right = 2;
    trace::tree(nodes, root, 2, "把 10 接到右边");
}
