#include "tree_exercise.hpp"

int main()
{
    using namespace tree_exercise;
    Link root;
    insertBalanced(root, 30);
    insertBalanced(root, 10);
    trace::tree(root.get(), root.get(), "先连接 30 和左孩子 10", false, true);

    insert(root, @NODE_VALUE@);
    refresh(*root->left);
    refresh(*root);
    trace::tree(root.get(), root->left.get(), "插入后检查高度差", false, true);

    if (balance(*root) > 1) {
        if (balance(*root->left) < 0) {
            rotateLeft(root->left);
            trace::tree(root.get(), root->left.get(), "左孩子左旋", false, true);
        }
        rotateRight(root);
        trace::tree(root.get(), root.get(), "根节点右旋", false, true);
    }
}
