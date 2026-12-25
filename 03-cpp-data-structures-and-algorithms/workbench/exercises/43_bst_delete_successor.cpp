#include "tree_exercise.hpp"

int main()
{
    tree_exercise::Link root;
    for (int key : {50, 30, 70, 20, 40, 35, 45})
        tree_exercise::insert(root, key);

    auto& target = root->left;
    auto* successor = &target->right;
    while ((*successor)->left)
        successor = &(*successor)->left;
    trace::tree(root.get(), successor->get(), "找出右子树最小节点");

    target->key = (*successor)->key;
    auto child = std::move((*successor)->right);
    *successor = std::move(child);
    trace::tree(root.get(), target.get(), "替换键并移除后继，原节点地址保持稳定");
}
