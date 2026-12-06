#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <algorithm>
#include <memory>
#include <vector>

namespace note_demos {

namespace lesson15 {

class RedBlackTree {
    enum class Color { red, black };
    struct Node {
        explicit Node(int key) : key(key) {}
        int key;
        Color color = Color::red;
        Node* parent = nullptr;
        std::unique_ptr<Node> left;
        std::unique_ptr<Node> right;
    };

public:
    void insert(int key)
    {
        Node* parent = nullptr;
        Node* current = root_.get();
        while (current != nullptr) {
            parent = current;
            if (key == current->key)
                return;
            current = key < current->key ? current->left.get() : current->right.get();
        }

        auto node = std::make_unique<Node>(key);
        node->parent = parent;
        Node* inserted = node.get();
        if (parent == nullptr)
            root_ = std::move(node);
        else if (key < parent->key)
            parent->left = std::move(node);
        else
            parent->right = std::move(node);

        fix_after_insert(inserted);
    }

    std::vector<int> values() const
    {
        std::vector<int> result;
        inorder(root_.get(), result);
        return result;
    }

    bool valid() const
    {
        if (root_ && root_->color != Color::black)
            return false;
        return check_node(root_.get(), nullptr, nullptr).valid;
    }

private:
    struct Check {
        bool valid;
        int black_height;
    };

    std::unique_ptr<Node> root_;

    static Color color_of(const Node* node)
    {
        return node == nullptr ? Color::black : node->color;
    }

    std::unique_ptr<Node>& owner_link(Node* node)
    {
        if (node->parent == nullptr)
            return root_;
        if (node->parent->left.get() == node)
            return node->parent->left;
        return node->parent->right;
    }

    void rotate_left(Node* pivot)
    {
        Node* old_parent = pivot->parent;
        auto& link = owner_link(pivot);
        auto old_root = std::move(link);
        auto new_root = std::move(old_root->right);
        old_root->right = std::move(new_root->left);
        if (old_root->right)
            old_root->right->parent = old_root.get();
        new_root->left = std::move(old_root);
        new_root->left->parent = new_root.get();
        new_root->parent = old_parent;
        link = std::move(new_root);
    }

    void rotate_right(Node* pivot)
    {
        Node* old_parent = pivot->parent;
        auto& link = owner_link(pivot);
        auto old_root = std::move(link);
        auto new_root = std::move(old_root->left);
        old_root->left = std::move(new_root->right);
        if (old_root->left)
            old_root->left->parent = old_root.get();
        new_root->right = std::move(old_root);
        new_root->right->parent = new_root.get();
        new_root->parent = old_parent;
        link = std::move(new_root);
    }

    void fix_after_insert(Node* node)
    {
        while (node != root_.get() && color_of(node->parent) == Color::red) {
            Node* parent = node->parent;
            Node* grandparent = parent->parent;
            if (parent == grandparent->left.get()) {
                Node* uncle = grandparent->right.get();
                if (color_of(uncle) == Color::red) {
                    parent->color = Color::black;
                    uncle->color = Color::black;
                    grandparent->color = Color::red;
                    node = grandparent;
                } else {
                    if (node == parent->right.get()) {
                        node = parent;
                        rotate_left(node);
                        parent = node->parent;
                        grandparent = parent->parent;
                    }
                    parent->color = Color::black;
                    grandparent->color = Color::red;
                    rotate_right(grandparent);
                }
            } else {
                Node* uncle = grandparent->left.get();
                if (color_of(uncle) == Color::red) {
                    parent->color = Color::black;
                    uncle->color = Color::black;
                    grandparent->color = Color::red;
                    node = grandparent;
                } else {
                    if (node == parent->left.get()) {
                        node = parent;
                        rotate_right(node);
                        parent = node->parent;
                        grandparent = parent->parent;
                    }
                    parent->color = Color::black;
                    grandparent->color = Color::red;
                    rotate_left(grandparent);
                }
            }
        }
        root_->color = Color::black;
    }

    static void inorder(const Node* node, std::vector<int>& result)
    {
        if (!node)
            return;
        inorder(node->left.get(), result);
        result.push_back(node->key);
        inorder(node->right.get(), result);
    }

    static Check check_node(const Node* node, const int* lower, const int* upper)
    {
        if (!node)
            return {true, 1};
        if ((lower && node->key <= *lower) || (upper && node->key >= *upper))
            return {false, 0};
        if (node->left && node->left->parent != node)
            return {false, 0};
        if (node->right && node->right->parent != node)
            return {false, 0};
        if (node->color == Color::red
            && (color_of(node->left.get()) == Color::red
                || color_of(node->right.get()) == Color::red))
            return {false, 0};

        const Check left = check_node(node->left.get(), lower, &node->key);
        const Check right = check_node(node->right.get(), &node->key, upper);
        const bool valid = left.valid && right.valid && left.black_height == right.black_height;
        const int black_height = left.black_height + (node->color == Color::black ? 1 : 0);
        return {valid, black_height};
    }
};

} // namespace lesson15

void day15(std::ostream& out)
{
    heading(out, "红黑树插入、旋转与不变量检查");

    lesson15::RedBlackTree tree;
    for (int value : {10, 20, 30, 15, 25, 5, 1, 40, 50, 60, 55})
        tree.insert(value);
    const auto sorted = tree.values();
    require(std::is_sorted(sorted.begin(), sorted.end()), "中序遍历结果不是有序的");
    require(tree.valid(), "红黑树颜色、父指针或黑高不变量被破坏");

    out << "插入 11 个键后，中序遍历={";
    for (std::size_t i = 0; i < sorted.size(); ++i) {
        if (i != 0) out << ',';
        out << sorted[i];
    }
    out << "}\n根为黑色、红节点没有红孩子，且每条根叶路径黑高相等。\n";
    out << "这是教学用插入实现；删除修复留作扩展，不代表生产容器。\n";
}

} // namespace note_demos
