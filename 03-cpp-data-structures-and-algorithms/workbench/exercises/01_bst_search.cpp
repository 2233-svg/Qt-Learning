#include "tree_exercise.hpp"

int main()
{
    const auto root = tree_exercise::sampleTree();
    const int target = @NODE_VALUE@;

    auto* current = root.get();
    while (current) {
        trace::tree(root.get(), current, "比较 " + std::to_string(current->key));
        if (target == current->key) {
            trace::tree(root.get(), current, "找到目标节点", true);
            return 0;
        }
        current = target < current->key ? current->left.get() : current->right.get();
    }
    trace::tree(root.get(), nullptr, "目标不存在，搜索结束");
}
