#include "trace_api.hpp"

struct Node {
    int value;
    Node* next = nullptr;
};

int main()
{
    Node first{7}, second{7}, third{9};
    first.next = &second;
    second.next = &third;
    trace::linkedList(&first, "两个值为 7 的节点有不同的地址");

    third.next = &second;
    trace::linkedList(&first, "尾节点的 next 指回第二个节点");

    third.next = nullptr;
    trace::linkedList(&first, "断开环，next 恢复为 nullptr");
}
