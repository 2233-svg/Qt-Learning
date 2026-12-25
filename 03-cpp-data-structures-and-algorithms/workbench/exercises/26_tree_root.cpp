#include "trace_api.hpp"

struct Node {
    int key;
    Node* left = nullptr;
    Node* right = nullptr;
};

int main()
{
    Node* root = nullptr;
    trace::tree(root, nullptr, "根指针暂时为空");

    Node first{@NODE_VALUE@};
    root = &first;
    trace::tree(root, root, "root 指向新节点");
}
