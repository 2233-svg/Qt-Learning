#include "trace_api.hpp"
#include <memory>

struct Node {
    int key;
    std::unique_ptr<Node> left, right;
};

int main()
{
    Node root{8};
    root.left = std::make_unique<Node>(3);
    root.right = std::make_unique<Node>(10);
    trace::tree(&root, root.left.get(), "准备删除左边的叶子 3");

    root.left.reset();
    trace::tree(&root, &root, "左孩子已释放，left 现在为 nullptr");
}
