#include "trace_api.hpp"

struct ListNode {
    int value;
    ListNode* next = nullptr;
};

int main()
{
    ListNode first{3};
    ListNode second{7};
    ListNode third{9};
    ListNode* head = &first;
    trace::linkedList(head, "初始只有头节点可达");

    first.next = &second;
    trace::linkedList(head, "让第一个节点指向第二个");

    second.next = &third;
    trace::linkedList(head, "让第二个节点指向第三个");
}
