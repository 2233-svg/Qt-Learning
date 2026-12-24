#include "trace_api.hpp"
#include <vector>

int main()
{
    std::vector<trace::TreeNode> nodes{{8, 1, 2}, {3}, {10}};
    const int root = 0;
    trace::tree(nodes, root, 1, "准备删除左边的叶子 3");

    // 先学解除父子连接。原来的存储槽位先保留，避免改动其他节点的下标。
    nodes[root].left = -1;
    trace::tree(nodes, root, root, "左孩子已从树上断开");
}
