#include "trace_api.hpp"

int main()
{
    using Node = trace::PointerTreeNode;
    Node middle{5}, right{10}, left{3, nullptr, &middle}, root{8, &left, &right};
    const int target = @NODE_VALUE@;

    const Node* current = &root;
    while (current) {
        trace::tree(&root, current, "比较查找值与当前节点");
        if (target == current->key) {
            trace::tree(&root, current, "找到目标节点", true);
            return 0;
        }
        current = target < current->key ? current->left : current->right;
    }
    trace::tree(&root, nullptr, "走到 nullptr，未找到");
}
