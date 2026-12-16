#include <iostream>

namespace {
struct Node {
    int value;
    bool red; // true=红，false=黑；空孩子也视为黑色。
    Node* left = nullptr;
    Node* right = nullptr;
};
}

void day15()
{
    // 这里只演示插入后的“左-左”冲突：父和新节点都是红色，叔叔为空（黑）。
    // 插入前后涉及的三个节点：
    //       10黑                  5黑
    //       /                    /   \
    //      5红      右旋+变色     1红  10红
    //      /
    //     1红（新插入）
    Node grand{10, false};
    Node parent{5, true};
    Node child{1, true};
    grand.left = &parent;
    parent.left = &child;
    Node* root = &grand;
    std::cout << "before: " << root->value << " <- "
              << root->left->value << " <- " << root->left->left->value << '\n';
    // before: 10 <- 5 <- 1

    // 1. 右旋：左孩子上升，原根成为它的右孩子，中间子树交给原根。
    Node* top = root->left;
    root->left = top->right;
    top->right = root;
    root = top;

    // 2. 新根变黑，原根变红。
    root->red = false;
    root->right->red = true;
    std::cout << "after: root=" << root->value
              << ", left=" << root->left->value
              << ", right=" << root->right->value << '\n';
    // after: root=5, left=1, right=10
    std::cout << "red: " << root->red << ' ' << root->left->red
              << ' ' << root->right->red << '\n'; // red: 0 1 1

    // 对照五条性质：节点红或黑；根黑；空叶黑；红节点无红孩子；各路径黑节点数相等。
    // 此时每条根到空叶路径都是：黑根 -> 红孩子 -> 黑色空叶，黑节点数均为 2。
    // 中序仍为 1, 5, 10，说明旋转保持二叉搜索树的大小关系。
    // TODO：按图写出左旋，处理 1黑 -> 5红 -> 10红 的“右-右”冲突。
    // TODO：画出 10黑 -> 5红 -> 7红；先左旋 5，再右旋 10。
    // TODO：画出祖父10黑、父5红、叔15红、新节点1红；仅变色如何修复？
    // 本文件是单种修复情况的分步演示，不是完整红黑树容器。
}

#ifndef CPP_NOTES_COMBINED
int main() { day15(); }
#endif
