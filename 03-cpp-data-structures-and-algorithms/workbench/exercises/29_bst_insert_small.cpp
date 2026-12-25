#include "trace_api.hpp"

int main()
{
    using Node = trace::PointerTreeNode;
    Node left{3}, right{10}, root{8, &left, &right};
    Node candidate{@NODE_VALUE@};
    Node* current = &root;

    while (current) {
        trace::tree(&root, current, "比较输入值与当前节点");
        if (candidate.key == current->key) {
            trace::tree(&root, current, "键已存在，保持原树");
            break;
        }

        Node*& child = candidate.key < current->key ? current->left : current->right;
        if (!child) {
            child = &candidate;
            trace::tree(&root, child, "在空指针处连接新节点");
            break;
        }
        current = child;
    }
}
