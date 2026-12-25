#include "tree_exercise.hpp"

int main()
{
    tree_exercise::Link root;
    for (int key : {50, 30, 70, 60, 65})
        tree_exercise::insert(root, key);

    auto& link = root->right->left;
    trace::tree(root.get(), link.get(), "节点 60 只有右孩子 65");

    auto child = std::move(link->right);
    link = std::move(child);
    trace::tree(root.get(), link.get(), "删除 60，原链接由 65 接替");
}
