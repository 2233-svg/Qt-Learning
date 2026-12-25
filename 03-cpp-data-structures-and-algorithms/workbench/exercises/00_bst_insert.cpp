#include "tree_exercise.hpp"

int main()
{
    auto root = tree_exercise::sampleTree();
    trace::tree(root.get(), nullptr, "初始二叉搜索树");

    const int key = @NODE_VALUE@;
    auto* link = &root;
    while (*link) {
        auto* current = link->get();
        trace::tree(root.get(), current, "比较 " + std::to_string(current->key));
        if (key == current->key) {
            trace::tree(root.get(), current, "发现重复值，保持原树");
            return 0;
        }
        link = key < current->key ? &current->left : &current->right;
    }

    *link = std::make_unique<tree_exercise::Node>(key);
    trace::tree(root.get(), link->get(), "新节点已接入空链接");
}
