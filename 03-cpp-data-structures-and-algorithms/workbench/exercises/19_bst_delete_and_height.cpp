#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <algorithm>
#include <functional>
#include <memory>
#include <vector>

struct Node {
    explicit Node(int value) : key(value) {}
    int key;
    int height = 1;
    std::unique_ptr<Node> left;
    std::unique_ptr<Node> right;
};

int nodeHeight(const std::unique_ptr<Node>& node)
{
    return node ? node->height : 0;
}

int treeHeight(const std::unique_ptr<Node>& node)
{
    return node ? 1 + std::max(treeHeight(node->left), treeHeight(node->right)) : 0;
}

void refreshHeight(Node& node)
{
    node.height = 1 + std::max(nodeHeight(node.left), nodeHeight(node.right));
}

std::unique_ptr<Node> rotateRight(std::unique_ptr<Node> top)
{
    auto newTop = std::move(top->left);
    top->left = std::move(newTop->right);
    refreshHeight(*top);
    newTop->right = std::move(top);
    refreshHeight(*newTop);
    return newTop;
}

std::unique_ptr<Node> rotateLeft(std::unique_ptr<Node> top)
{
    auto newTop = std::move(top->right);
    top->right = std::move(newTop->left);
    refreshHeight(*top);
    newTop->left = std::move(top);
    refreshHeight(*newTop);
    return newTop;
}

std::unique_ptr<Node> avlInsert(std::unique_ptr<Node> node, int key)
{
    if (!node)
        return std::make_unique<Node>(key);
    if (key < node->key)
        node->left = avlInsert(std::move(node->left), key);
    else if (key > node->key)
        node->right = avlInsert(std::move(node->right), key);
    else
        return node;

    refreshHeight(*node);
    const int balance = nodeHeight(node->left) - nodeHeight(node->right);
    if (balance > 1) {
        if (key > node->left->key)
            node->left = rotateLeft(std::move(node->left));
        return rotateRight(std::move(node));
    }
    if (balance < -1) {
        if (key < node->right->key)
            node->right = rotateRight(std::move(node->right));
        return rotateLeft(std::move(node));
    }
    return node;
}

int main()
{
    std::unique_ptr<Node> root;
    auto insert = [&](int key) {
        auto* link = &root;
        while (*link) {
            trace::emitMessage("插入比较 " + std::to_string(key)
                               + " 与 " + std::to_string((*link)->key));
            link = key < (*link)->key ? &(*link)->left : &(*link)->right;
        }
        *link = std::make_unique<Node>(key);
    };
    std::function<int(const std::unique_ptr<Node>&)> snapshot = [&](const auto& node) {
        if (!node)
            return -1;
        std::vector<trace::TreeNode> nodes;
        std::function<int(const Node&)> copy = [&](const Node& current) {
            const int id = static_cast<int>(nodes.size());
            nodes.push_back({current.key, -1, -1, current.height});
            const int left = current.left ? copy(*current.left) : -1;
            const int right = current.right ? copy(*current.right) : -1;
            nodes[static_cast<std::size_t>(id)].left = left;
            nodes[static_cast<std::size_t>(id)].right = right;
            return id;
        };
        const int treeRoot = copy(*node);
        trace::tree(nodes, treeRoot, treeRoot, "树形结构快照");
        return treeRoot;
    };
    auto erase = [&](auto&& self, std::unique_ptr<Node>& node, int key) -> bool {
        if (!node)
            return false;
        trace::emitMessage("查找待删除节点 " + std::to_string(key)
                           + "，当前节点 " + std::to_string(node->key));
        if (key < node->key)
            return self(self, node->left, key);
        if (key > node->key)
            return self(self, node->right, key);

        if (!node->left) {
            node = std::move(node->right);
            return true;
        }
        if (!node->right) {
            node = std::move(node->left);
            return true;
        }
        Node* successor = node->right.get();
        while (successor->left)
            successor = successor->left.get();
        const int replacement = successor->key;
        node->key = replacement;
        return self(self, node->right, replacement);
    };

    for (int key : {50, 30, 70, 20, 25, 40, 60, 65, 80})
        insert(key);
    trace::emitMessage("删除 20：叶子节点");
    erase(erase, root, 20);
    (void)snapshot(root);
    trace::emitMessage("删除 60：只有一个右子节点");
    erase(erase, root, 60);
    (void)snapshot(root);
    trace::emitMessage("删除 30：有两个子节点，用中序后继替换");
    erase(erase, root, 30);
    (void)snapshot(root);

    std::unique_ptr<Node> plain;
    std::unique_ptr<Node> balanced;
    for (int key = 1; key <= 15; ++key) {
        auto* link = &plain;
        while (*link)
            link = &(*link)->right;
        *link = std::make_unique<Node>(key);
        balanced = avlInsert(std::move(balanced), key);
    }
    auto publishComparison = [&](const std::unique_ptr<Node>& tree,
                                 const char* name, int height) {
        std::vector<trace::TreeNode> nodes;
        std::function<int(const Node&)> copy = [&](const Node& node) {
            const int id = static_cast<int>(nodes.size());
            nodes.push_back({node.key, -1, -1, node.height});
            const int left = node.left ? copy(*node.left) : -1;
            const int right = node.right ? copy(*node.right) : -1;
            nodes[static_cast<std::size_t>(id)].left = left;
            nodes[static_cast<std::size_t>(id)].right = right;
            nodes[static_cast<std::size_t>(id)].height = 1 + std::max(
                left < 0 ? 0 : nodes[static_cast<std::size_t>(left)].height,
                right < 0 ? 0 : nodes[static_cast<std::size_t>(right)].height);
            return id;
        };
        const int treeRoot = copy(*tree);
        trace::tree(nodes, treeRoot, treeRoot,
                    std::string(name) + "，高度=" + std::to_string(height), false, true);
    };
    publishComparison(plain, "普通 BST 顺序插入 15 个键", treeHeight(plain));
    publishComparison(balanced, "AVL 顺序插入后通过旋转保持平衡", treeHeight(balanced));
}
