#include "trace_api.hpp"
// trace_api.hpp 将每一步的完整树快照发送到右侧画布。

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

    // 每个比较、连接和删除步骤都带上当时的整棵树，播放时画布不会退化成文字页。
    auto showTree = [&](const Node* treeRoot, const Node* active,
                        const std::string& message, bool showHeight = false) {
        std::vector<trace::TreeNode> nodes;
        std::vector<const Node*> nodePointers;
        std::function<int(const Node&)> copy = [&](const Node& current) {
            const int id = static_cast<int>(nodes.size());
            nodes.push_back({current.key, -1, -1, current.height});
            nodePointers.push_back(&current);

            const int left = current.left ? copy(*current.left) : -1;
            const int right = current.right ? copy(*current.right) : -1;
            nodes[static_cast<std::size_t>(id)].left = left;
            nodes[static_cast<std::size_t>(id)].right = right;
            nodes[static_cast<std::size_t>(id)].height = 1 + std::max(
                left < 0 ? 0 : nodes[static_cast<std::size_t>(left)].height,
                right < 0 ? 0 : nodes[static_cast<std::size_t>(right)].height);
            return id;
        };

        const int treeRootId = treeRoot ? copy(*treeRoot) : -1;
        int activeId = -1;
        for (std::size_t index = 0; index < nodePointers.size(); ++index) {
            if (nodePointers[index] == active) {
                activeId = static_cast<int>(index);
                break;
            }
        }
        trace::tree(nodes, treeRootId, activeId, message, false, showHeight);
    };

    auto insert = [&](int key) {
        if (!root) {
            root = std::make_unique<Node>(key);
            showTree(root.get(), root.get(), "创建根节点 " + std::to_string(key));
            return;
        }

        Node* current = root.get();
        while (current) {
            showTree(root.get(), current, "插入比较 " + std::to_string(key)
                     + " 与节点 " + std::to_string(current->key));
            if (key == current->key) {
                showTree(root.get(), current, "发现重复值，树保持不变");
                return;
            }

            auto& child = key < current->key ? current->left : current->right;
            if (child) {
                current = child.get();
                continue;
            }

            child = std::make_unique<Node>(key);
            showTree(root.get(), child.get(), "把节点 " + std::to_string(key)
                     + (key < current->key ? " 接到左边" : " 接到右边"));
            return;
        }
    };

    auto erase = [&](auto&& self, std::unique_ptr<Node>& node, int key) -> bool {
        if (!node)
            return false;

        showTree(root.get(), node.get(), "查找待删除节点 " + std::to_string(key)
                 + "，当前节点 " + std::to_string(node->key));
        if (key < node->key)
            return self(self, node->left, key);
        if (key > node->key)
            return self(self, node->right, key);

        if (!node->left) {
            const int removed = node->key;
            // 先把孩子移出来，才可以销毁旧节点及其成员。
            auto replacement = std::move(node->right);
            node = std::move(replacement);
            showTree(root.get(), node.get(), "删除 " + std::to_string(removed)
                     + (node ? "，由右子树接上原位置" : "，断开叶子与父节点的连接"));
            return true;
        }
        if (!node->right) {
            const int removed = node->key;
            auto replacement = std::move(node->left);
            node = std::move(replacement);
            showTree(root.get(), node.get(), "删除 " + std::to_string(removed)
                     + "，由左子树接上原位置");
            return true;
        }

        Node* successor = node->right.get();
        while (successor->left)
            successor = successor->left.get();
        const int replacement = successor->key;
        showTree(root.get(), successor, "找到中序后继 " + std::to_string(replacement));
        node->key = replacement;
        const bool removed = self(self, node->right, replacement);
        showTree(root.get(), node.get(), "用中序后继替换并删除原后继");
        return removed;
    };

    for (int key : {50, 30, 70, 20, 25, 40, 60, 65, 80})
        insert(key);

    showTree(root.get(), root.get(), "删除 25：叶子节点");
    erase(erase, root, 25);
    showTree(root.get(), root.get(), "叶子节点删除完成");
    showTree(root.get(), root.get(), "删除 60：只有一个右子节点");
    erase(erase, root, 60);
    showTree(root.get(), root.get(), "单子节点删除完成");
    showTree(root.get(), root.get(), "删除 30：有两个子节点");
    erase(erase, root, 30);
    showTree(root.get(), root.get(), "双子节点删除完成");

    std::unique_ptr<Node> plain;
    std::unique_ptr<Node> balanced;
    auto insertPlain = [&](int key) {
        auto* link = &plain;
        while (*link) {
            showTree(plain.get(), link->get(), "普通 BST 比较待插入值 "
                     + std::to_string(key) + " 与节点 " + std::to_string((*link)->key));
            link = key < (*link)->key ? &(*link)->left : &(*link)->right;
        }
        *link = std::make_unique<Node>(key);
        showTree(plain.get(), link->get(), "普通 BST 插入 " + std::to_string(key));
    };

    for (int key = 1; key <= 15; ++key) {
        insertPlain(key);
        balanced = avlInsert(std::move(balanced), key);
        showTree(balanced.get(), balanced.get(), "AVL 插入 " + std::to_string(key)
                 + " 并完成旋转检查");
    }

    showTree(plain.get(), plain.get(), "普通 BST 顺序插入 15 个键，高度="
             + std::to_string(treeHeight(plain)), true);
    showTree(balanced.get(), balanced.get(), "AVL 顺序插入后通过旋转保持平衡，高度="
             + std::to_string(treeHeight(balanced)), true);
}
