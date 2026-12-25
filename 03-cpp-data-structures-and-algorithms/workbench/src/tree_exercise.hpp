#pragma once

#include "trace_api.hpp"

namespace tree_exercise {

struct Node {
    int key;
    std::unique_ptr<Node> left;
    std::unique_ptr<Node> right;
    int height = 1;
};

using Link = std::unique_ptr<Node>;

inline void insert(Link& root, int key)
{
    auto* link = &root;
    while (*link && (*link)->key != key)
        link = key < (*link)->key ? &(*link)->left : &(*link)->right;
    if (!*link)
        *link = std::make_unique<Node>(key);
}

inline Link sampleTree()
{
    Link root;
    for (int key : {8, 3, 10, 1, 6, 14, 4, 7, 13})
        insert(root, key);
    return root;
}

inline int depth(const Link& node)
{
    return node ? 1 + std::max(depth(node->left), depth(node->right)) : 0;
}

inline int height(const Link& node)
{
    return node ? node->height : 0;
}

inline int balance(const Node& node)
{
    return height(node.left) - height(node.right);
}

inline void refresh(Node& node)
{
    node.height = 1 + std::max(height(node.left), height(node.right));
}

inline void rotateRight(Link& top)
{
    auto pivot = std::move(top->left);
    top->left = std::move(pivot->right);
    refresh(*top);
    pivot->right = std::move(top);
    refresh(*pivot);
    top = std::move(pivot);
}

inline void rotateLeft(Link& top)
{
    auto pivot = std::move(top->right);
    top->right = std::move(pivot->left);
    refresh(*top);
    pivot->left = std::move(top);
    refresh(*pivot);
    top = std::move(pivot);
}

inline void insertBalanced(Link& node, int key)
{
    if (!node) {
        node = std::make_unique<Node>(key);
        return;
    }
    if (key == node->key)
        return;

    insertBalanced(key < node->key ? node->left : node->right, key);
    refresh(*node);
    if (balance(*node) > 1) {
        if (balance(*node->left) < 0)
            rotateLeft(node->left);
        rotateRight(node);
    } else if (balance(*node) < -1) {
        if (balance(*node->right) > 0)
            rotateRight(node->right);
        rotateLeft(node);
    }
}

} // namespace tree_exercise
