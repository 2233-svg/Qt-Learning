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
        // 新节点先标红：这样插入不会立即改变任一路径的黑节点数量。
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
        // 先按普通二叉搜索树规则寻找插入位置。
        Node* parent = nullptr;
        Node* current = root_.get();
        while (current != nullptr) {
            parent = current;
            if (key == current->key)
                return;
            current = key < current->key ? current->left.get() : current->right.get();
        }

        // unique_ptr 拥有子节点；parent 是非拥有型回指，便于向上修复颜色。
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

    // 中序遍历二叉搜索树会按键值升序收集节点。
    std::vector<int> values() const
    {
        std::vector<int> result;
        inorder(root_.get(), result);
        return result;
    }

    bool valid() const
    {
        // 红黑树根必须为黑色；递归检查其余排序、颜色、父指针和黑高规则。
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
        // 把空孩子视为黑色叶子，简化修复和性质检查。
        return node == nullptr ? Color::black : node->color;
    }

    std::unique_ptr<Node>& owner_link(Node* node)
    {
        // 返回真正拥有 node 的 unique_ptr 引用，旋转后才能安全替换子树根。
        if (node->parent == nullptr)
            return root_;
        if (node->parent->left.get() == node)
            return node->parent->left;
        return node->parent->right;
    }

    void rotate_left(Node* pivot)
    {
        // 左旋：pivot 的右孩子上升，原 pivot 成为新根的左孩子。
        // 先保存父节点和拥有链接，旋转过程中同步修正所有 parent 回指。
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
        // 右旋与左旋镜像：pivot 的左孩子上升，原 pivot 成为新根的右孩子。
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
        // 只有“父节点为红”会违反红节点不能相邻的规则；祖父节点此时必然存在。
        while (node != root_.get() && color_of(node->parent) == Color::red) {
            Node* parent = node->parent;
            Node* grandparent = parent->parent;
            if (parent == grandparent->left.get()) {
                Node* uncle = grandparent->right.get();
                if (color_of(uncle) == Color::red) {
                    // 叔叔为红：父和叔变黑、祖父变红，再向上检查祖父。
                    parent->color = Color::black;
                    uncle->color = Color::black;
                    grandparent->color = Color::red;
                    node = grandparent;
                } else {
                    // 叔叔为黑且呈“内侧折线”时，先旋转父节点化成外侧形状。
                    if (node == parent->right.get()) {
                        node = parent;
                        rotate_left(node);
                        parent = node->parent;
                        grandparent = parent->parent;
                    }
                    // 外侧形状：父变黑、祖父变红，再旋转祖父恢复平衡。
                    parent->color = Color::black;
                    grandparent->color = Color::red;
                    rotate_right(grandparent);
                }
            } else {
                Node* uncle = grandparent->left.get();
                if (color_of(uncle) == Color::red) {
                    // 对称情况：父和叔变黑、祖父变红，继续向上修复。
                    parent->color = Color::black;
                    uncle->color = Color::black;
                    grandparent->color = Color::red;
                    node = grandparent;
                } else {
                    // 叔叔为黑；若节点在内侧，先旋转父节点转换成外侧形状。
                    if (node == parent->left.get()) {
                        node = parent;
                        rotate_right(node);
                        parent = node->parent;
                        grandparent = parent->parent;
                    }
                    // 对称地旋转祖父节点，并交换父/祖父颜色。
                    parent->color = Color::black;
                    grandparent->color = Color::red;
                    rotate_left(grandparent);
                }
            }
        }
        // 根节点始终收敛为黑色。
        root_->color = Color::black;
    }

    static void inorder(const Node* node, std::vector<int>& result)
    {
        if (!node)
            return;
        // 左、根、右的访问顺序对应升序结果。
        inorder(node->left.get(), result);
        result.push_back(node->key);
        inorder(node->right.get(), result);
    }

    static Check check_node(const Node* node, const int* lower, const int* upper)
    {
        // 空叶子贡献黑高 1；lower/upper 限定当前节点允许的搜索树区间。
        if (!node)
            return {true, 1};
        if ((lower && node->key <= *lower) || (upper && node->key >= *upper))
            return {false, 0};
        if (node->left && node->left->parent != node)
            return {false, 0};
        if (node->right && node->right->parent != node)
            return {false, 0};
        // 红节点不能有红孩子；黑高还必须在左右子树间相同。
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

    // 这组插入顺序会触发重着色和旋转；重复 key 会被忽略。
    lesson15::RedBlackTree tree;
    for (int value : {10, 20, 30, 15, 25, 5, 1, 40, 50, 60, 55})
        tree.insert(value);
    // 用结果检查两件事：搜索树中序有序，且红黑树结构不变量成立。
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
