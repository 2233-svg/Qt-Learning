#include "trace_api.hpp"

int main()
{
    trace::PointerTreeNode root{8}, left{3}, right{10};
    trace::tree(&root, &root, "先创建根节点");

    root.left = &left;
    trace::tree(&root, root.left, "left 指向节点 3");

    root.right = &right;
    trace::tree(&root, root.right, "right 指向节点 10");
}
