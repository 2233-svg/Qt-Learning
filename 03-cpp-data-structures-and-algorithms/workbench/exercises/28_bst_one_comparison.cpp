#include "trace_api.hpp"

int main()
{
    trace::PointerTreeNode root{8}, candidate{@NODE_VALUE@};
    trace::tree(&root, &root, "先比较输入值和根节点");

    if (candidate.key < root.key)
        root.left = &candidate;
    else if (candidate.key > root.key)
        root.right = &candidate;

    const bool sameKey = candidate.key == root.key;
    trace::tree(&root, sameKey ? &root : &candidate,
                sameKey ? "值相等，保持原树" : "把候选节点接到对应的一边");
}
