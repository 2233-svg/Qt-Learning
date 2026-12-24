#include "trace_api.hpp"

// value 保存数据，next 保存下一个节点的地址。
struct ListNode {
    int value;
    ListNode* next = nullptr;
};

int main()
{
    ListNode first{3};
    ListNode* head = &first;    // 头指针保存第一个节点的地址。
    trace::linkedList(head, "头节点已创建，next 为空");
}
