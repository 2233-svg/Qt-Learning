#include "lesson_trace.hpp"  // 把观察值送到右侧。

struct Node { int key; Node* left = nullptr; Node* right = nullptr; };

void rotate(Node*& root)
{
    Node* pivot = root->left;
    root->left = pivot->right;
    pivot->right = root;
    root = pivot;
}

void observe(const char* step, const Node* root)
{
    lesson::step(step, {{"根", lesson::number(root->key)},
        {"左孩子", root->left ? lesson::number(root->left->key) : "空"},
        {"右孩子", root->right ? lesson::number(root->right->key) : "空"}});
}

int main()
{
    Node little{3}, middle{7, &little}, top{10, &middle};
    Node* root = &top;
    observe("右旋前", root);
    rotate(root);
    observe("右旋后", root);
}
