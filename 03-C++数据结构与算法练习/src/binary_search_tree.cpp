#include "demos.hpp"

#include "check.hpp"
#include <iostream>
#include <memory>
#include <vector>

namespace {
struct Node { int key; std::unique_ptr<Node> left, right; explicit Node(int v) : key(v) {} };
void insert(std::unique_ptr<Node>& node, int key) {
    if (!node) node = std::make_unique<Node>(key);
    else if (key < node->key) insert(node->left, key);
    else if (key > node->key) insert(node->right, key); // 本例忽略重复键
}
bool contains(const std::unique_ptr<Node>& node, int key) {
    if (!node) return false;
    if (key == node->key) return true;
    return contains(key < node->key ? node->left : node->right, key);
}
void inorder(const std::unique_ptr<Node>& node, std::vector<int>& out) {
    if (!node) return;
    inorder(node->left, out); out.push_back(node->key); inorder(node->right, out);
}
void run(std::ostream& out) {
    std::unique_ptr<Node> root;
    for (int v : {8, 3, 10, 1, 6, 14, 4, 7, 13}) insert(root, v);
    std::vector<int> ordered; inorder(root, ordered);
    CHECK((ordered == std::vector<int>{1, 3, 4, 6, 7, 8, 10, 13, 14}));
    CHECK(contains(root, 13) && !contains(root, 2));
    out << "二叉搜索树：unique_ptr 管理节点，前序建树、中序有序，查询用例通过。\n";
}
}
namespace dsa { void demo_tree(std::ostream& out) { run(out); } }
