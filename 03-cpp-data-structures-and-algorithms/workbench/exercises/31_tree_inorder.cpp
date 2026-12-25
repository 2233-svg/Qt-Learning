#include "trace_api.hpp"

using Node = trace::PointerTreeNode;

void visitInOrder(const Node* root, const Node* current)
{
    if (!current)
        return;

    visitInOrder(root, current->left);
    trace::tree(root, current, "访问 " + std::to_string(current->key));
    visitInOrder(root, current->right);
}

int main()
{
    Node middle{5}, right{10}, left{3, nullptr, &middle}, root{8, &left, &right};
    trace::tree(&root, nullptr, "准备中序遍历");
    visitInOrder(&root, &root);
}
