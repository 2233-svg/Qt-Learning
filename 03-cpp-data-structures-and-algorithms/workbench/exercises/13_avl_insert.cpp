#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <algorithm>
#include <functional>
#include <vector>

int main()
{
    std::vector<trace::TreeNode> nodes;
    int root = -1;
    auto showTree = [&](int treeRoot, int active, const std::string& message) {
        trace::tree(nodes, treeRoot, active, message, false, true);
    };
    auto height = [&](int node) {
        return node < 0 ? 0 : nodes[static_cast<std::size_t>(node)].height;
    };
    auto updateHeight = [&](int node) {
        auto& current = nodes[static_cast<std::size_t>(node)];
        current.height = 1 + std::max(height(current.left), height(current.right));
    };
    auto rotateRight = [&](int top) {
        const int newTop = nodes[static_cast<std::size_t>(top)].left;
        const int middle = nodes[static_cast<std::size_t>(newTop)].right;
        nodes[static_cast<std::size_t>(newTop)].right = top;
        nodes[static_cast<std::size_t>(top)].left = middle;
        updateHeight(top);
        updateHeight(newTop);
        return newTop;
    };
    auto rotateLeft = [&](int top) {
        const int newTop = nodes[static_cast<std::size_t>(top)].right;
        const int middle = nodes[static_cast<std::size_t>(newTop)].left;
        nodes[static_cast<std::size_t>(newTop)].left = top;
        nodes[static_cast<std::size_t>(top)].right = middle;
        updateHeight(top);
        updateHeight(newTop);
        return newTop;
    };

    // 用父节点编号定位链接，避免持有 vector 扩容前的引用。
    auto link = [&](int parent, bool left) -> int& {
        if (parent < 0)
            return root;
        auto& node = nodes[static_cast<std::size_t>(parent)];
        return left ? node.left : node.right;
    };
    std::function<void(int, bool, int)> insert = [&](int parent, bool left, int key) {
        const int node = link(parent, left);
        if (node < 0) {
            nodes.push_back({key});
            const int created = static_cast<int>(nodes.size()) - 1;
            link(parent, left) = created;
            showTree(root, created, "连接新节点 " + std::to_string(key));
            return;
        }

        const int currentKey = nodes[static_cast<std::size_t>(node)].key;
        showTree(root, node, "比较 " + std::to_string(key)
                 + " 与节点 " + std::to_string(currentKey));
        if (key == currentKey) {
            showTree(root, node, "重复键，保持原树");
            return;
        }

        insert(node, key < currentKey, key);
        updateHeight(node);
        const int balance = height(nodes[static_cast<std::size_t>(node)].left)
            - height(nodes[static_cast<std::size_t>(node)].right);
        showTree(root, node,
                 "更新高度，平衡因子 = " + std::to_string(balance));

        if (balance > 1) {
            const int child = link(node, true);
            if (key > nodes[static_cast<std::size_t>(child)].key) {
                link(node, true) = rotateLeft(child);
                showTree(root, link(node, true), "双旋第一步：左子树左旋");
            }
            link(parent, left) = rotateRight(node);
            showTree(root, link(parent, left), "失衡，执行右旋");
        } else if (balance < -1) {
            const int child = link(node, false);
            if (key < nodes[static_cast<std::size_t>(child)].key) {
                link(node, false) = rotateRight(child);
                showTree(root, link(node, false), "双旋第一步：右子树右旋");
            }
            link(parent, left) = rotateLeft(node);
            showTree(root, link(parent, left), "失衡，执行左旋");
        }
    };

    for (int key : {30, 20, 10, 25, 28, 27, 5, 40, 50}) {
        insert(-1, false, key);
        showTree(root, root,
                 "插入 " + std::to_string(key) + " 完成，AVL 高度已更新");
    }
}
