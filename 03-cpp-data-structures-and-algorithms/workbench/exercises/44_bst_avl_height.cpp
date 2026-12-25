#include "tree_exercise.hpp"

int main()
{
    using namespace tree_exercise;
    Link plain, balanced;

    for (int key = 1; key <= 15; ++key) {
        insert(plain, key);
        trace::tree(plain.get(), plain.get(), "普通 BST 插入 " + std::to_string(key));
        insertBalanced(balanced, key);
        trace::tree(balanced.get(), balanced.get(), "AVL 插入 " + std::to_string(key),
                    false, true);
    }

    trace::tree(plain.get(), plain.get(), "普通 BST 高度=" + std::to_string(depth(plain)));
    trace::tree(balanced.get(), balanced.get(), "AVL 高度=" + std::to_string(depth(balanced)),
                false, true);
}
