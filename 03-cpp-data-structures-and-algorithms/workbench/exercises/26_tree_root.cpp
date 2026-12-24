#include "trace_api.hpp" // 工作台画布接口
#include <vector>

int main()
{
    std::vector<trace::TreeNode> nodes;
    trace::tree(nodes, -1, -1, "还没有根节点");

    // 第一个节点放在下标 0。它的左右孩子默认都是 -1，表示没有孩子。
    nodes.push_back({@NODE_VALUE@});
    const int root = 0;
    trace::tree(nodes, root, root, "创建根节点");
}
