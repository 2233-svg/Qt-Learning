#include "trace_api.hpp"

int main()
{
    using Node = trace::PointerTreeNode;
    Node lower{2}, middle{6}, left{4, &lower, &middle}, top{8, &left};
    Node* root = &top;
    trace::tree(root, root, "右旋前，根是 8");

    Node* newRoot = root->left;
    root->left = newRoot->right;
    newRoot->right = root;
    root = newRoot;
    trace::tree(root, root, "右旋后，根是 4");
}
