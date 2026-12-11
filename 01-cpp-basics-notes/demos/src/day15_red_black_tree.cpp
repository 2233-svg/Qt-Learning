#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <algorithm>
#include <memory>
#include <vector>

// 本节是进阶练习：先按二叉搜索树插入，再用重着色/旋转恢复红黑树平衡。
// 建议阅读顺序：Node 所有权 -> insert -> rotate -> fix_after_insert -> valid。
namespace note_demos {

namespace lesson15 {

class RedBlackTree {
    // enum class 是强类型枚举；Color::red/black 必须带范围，避免名字污染外层。
    enum class Color { red, black };
    struct Node {
        // 新节点先标红：插入红节点不会增加任一路径的黑节点数量，修复更简单。
        // explicit 禁止 int 隐式转换成 Node，创建节点时必须明确传 key。
        explicit Node(int key) : key(key) {}
        int key;
        Color color = Color::red;
        // parent 是非拥有型裸指针，只用于向上访问；left/right 负责拥有子节点。
        Node* parent = nullptr;
        // unique_ptr 独占每个节点，树销毁时递归释放子树，不需要手写 delete。
        std::unique_ptr<Node> left;
        std::unique_ptr<Node> right;
    };

public:
    void insert(int key)
    {
        // 第一步：按二叉搜索树规则向下找插入位置；小的进左子树，大的进右子树。
        Node* parent = nullptr;
        Node* current = root_.get();
        while (current != nullptr) {
            parent = current;
            // 本示例不保存重复键，发现相同 key 就结束插入。
            if (key == current->key)
                return;
            current = key < current->key ? current->left.get() : current->right.get();
        }

        // make_unique 分配并构造节点，返回 unique_ptr，异常安全地建立所有权。
        // auto 从 make_unique 返回值推导为 unique_ptr<Node>，避免重复写长类型名。
        auto node = std::make_unique<Node>(key);
        node->parent = parent;
        // get() 只借出裸指针，不转移所有权；后续修复期间 node 仍由树拥有。
        Node* inserted = node.get();
        // move 将 unique_ptr 所有权转交给根或父节点的左/右链接；移动后 node 为空。
        if (parent == nullptr)
            root_ = std::move(node);
        else if (key < parent->key)
            parent->left = std::move(node);
        else
            parent->right = std::move(node);

        fix_after_insert(inserted);
    }

    // 中序遍历按“左子树、当前节点、右子树”访问，因此结果是升序。
    std::vector<int> values() const
    {
        std::vector<int> result;
        inorder(root_.get(), result);
        return result;
    }

    // valid 不修树，只检查红黑树与二叉搜索树的不变量是否成立。
    bool valid() const
    {
        // 红黑树根必须为黑色；递归检查其余排序、颜色、父指针和黑高规则。
        if (root_ && root_->color != Color::black)
            return false;
        return check_node(root_.get(), nullptr, nullptr).valid;
    }

private:
    struct Check {
        // 一次递归同时返回“子树是否有效”和“从子树根到空叶子的黑高”。
        bool valid;
        int black_height;
    };

    std::unique_ptr<Node> root_;

    static Color color_of(const Node* node)
    {
        // 红黑树把空孩子视为黑色叶子；统一通过此函数读取颜色可减少空指针分支。
        return node == nullptr ? Color::black : node->color;
    }

    std::unique_ptr<Node>& owner_link(Node* node)
    {
        // 返回拥有 node 的 unique_ptr 链接：可能是整棵树 root_，也可能是父节点的孩子。
        // & 表示返回引用，旋转可直接替换原链接，而不是只改临时副本。
        if (node->parent == nullptr)
            return root_;
        if (node->parent->left.get() == node)
            return node->parent->left;
        return node->parent->right;
    }

    void rotate_left(Node* pivot)
    {
        // 左旋结构：                 x                 y
        //                              \               / \
        //                               y     ->      x   C
        //                              / \             \
        //                             B   C             B
        // 旋转只改链接，不移动 Node 本身；所以每条 parent 回指都要同步更新。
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
        // 右旋是左旋的镜像：pivot 的左孩子上升，原 pivot 成为新根的右孩子。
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
        // 插入点是红色。只有父节点也为红时才违反“红节点不能有红孩子”。
        // 红色父节点不可能是黑色根，所以此循环里父节点必有祖父节点。
        while (node != root_.get() && color_of(node->parent) == Color::red) {
            Node* parent = node->parent;
            Node* grandparent = parent->parent;
            if (parent == grandparent->left.get()) {
                Node* uncle = grandparent->right.get();
                if (color_of(uncle) == Color::red) {
                    // 情况 1：叔叔为红。父/叔变黑、祖父变红；可能把红红冲突推到上一层。
                    parent->color = Color::black;
                    uncle->color = Color::black;
                    grandparent->color = Color::red;
                    node = grandparent;
                } else {
                    // 情况 2：叔叔为黑，且节点是父节点的右孩子（左-右折线）。
                    // 先左旋父节点，转成左-左直线，再统一按情况 3 处理。
                    if (node == parent->right.get()) {
                        node = parent;
                        rotate_left(node);
                        parent = node->parent;
                        grandparent = parent->parent;
                    }
                    // 情况 3：父变黑、祖父变红，再右旋祖父；高度恢复且不变量成立。
                    parent->color = Color::black;
                    grandparent->color = Color::red;
                    rotate_right(grandparent);
                }
            } else {
                Node* uncle = grandparent->left.get();
                if (color_of(uncle) == Color::red) {
                    // 对称的情况 1：叔叔为红，父/叔变黑、祖父变红，冲突向上检查。
                    parent->color = Color::black;
                    uncle->color = Color::black;
                    grandparent->color = Color::red;
                    node = grandparent;
                } else {
                    // 对称的情况 2：右-左折线，先右旋父节点，转成右-右直线。
                    if (node == parent->left.get()) {
                        node = parent;
                        rotate_right(node);
                        parent = node->parent;
                        grandparent = parent->parent;
                    }
                    // 对称的情况 3：父变黑、祖父变红，再左旋祖父。
                    parent->color = Color::black;
                    grandparent->color = Color::red;
                    rotate_left(grandparent);
                }
            }
        }
        // 所有修复完成后根必须为黑色；root_ 非空，因为 insert 已插入节点。
        root_->color = Color::black;
    }

    static void inorder(const Node* node, std::vector<int>& result)
    {
        if (!node)
            return;
        // 递归访问左、根、右；push_back 将 key 追加到结果末尾。
        inorder(node->left.get(), result);
        result.push_back(node->key);
        inorder(node->right.get(), result);
    }

    static Check check_node(const Node* node, const int* lower, const int* upper)
    {
        // 空孩子当作黑色叶子，黑高记为 1。lower/upper 是可选的搜索树上下界。
        // nullptr 表示没有对应边界；递归时把当前 key 作为子树的新边界。
        if (!node)
            return {true, 1};
        if ((lower && node->key <= *lower) || (upper && node->key >= *upper))
            return {false, 0};
        if (node->left && node->left->parent != node)
            return {false, 0};
        if (node->right && node->right->parent != node)
            return {false, 0};
        // 规则：红节点不能有红孩子；所有根到叶路径必须有相同数量的黑节点。
        if (node->color == Color::red
            && (color_of(node->left.get()) == Color::red
                || color_of(node->right.get()) == Color::red))
            return {false, 0};

        const Check left = check_node(node->left.get(), lower, &node->key);
        const Check right = check_node(node->right.get(), &node->key, upper);
        // 左右子树都有效且黑高相等，当前子树才有效；黑节点自身再给黑高加一。
        const bool valid = left.valid && right.valid && left.black_height == right.black_height;
        const int black_height = left.black_height + (node->color == Color::black ? 1 : 0);
        return {valid, black_height};
    }
};

} // namespace lesson15

void day15(std::ostream& out)
{
    heading(out, "红黑树插入、旋转与不变量检查");

    // 这组插入顺序会触发重着色、内侧/外侧旋转；本实现会忽略重复 key。
    lesson15::RedBlackTree tree;
    for (int value : {10, 20, 30, 15, 25, 5, 1, 40, 50, 60, 55})
        tree.insert(value);
    // 两项验证：中序结果有序（搜索树规则），valid 为真（颜色/父指针/黑高规则）。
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

    // TODO：分别插入 {10, 5, 1}、{10, 5, 7}、{10, 5, 15, 1}，预测触发的修复情况。
    // TODO：让 values() 输出每个节点的颜色，观察插入后重着色和旋转造成的变化。
    // TODO：实现查找 key；再思考删除为何比插入需要更多修复情形。
}

} // namespace note_demos
