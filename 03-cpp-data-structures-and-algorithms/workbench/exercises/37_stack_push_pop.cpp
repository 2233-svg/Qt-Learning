#include "trace_api.hpp"
#include <vector>

int main()
{
    // 用 vector 的末尾作为栈顶。字符用整数编码保存给画布。
    std::vector<int> stack;
    stack.push_back('A');
    trace::stack(stack, "A 先入栈");

    stack.push_back('B');
    trace::stack(stack, "B 后入栈，位于栈顶");

    stack.pop_back();
    trace::stack(stack, "B 先出栈，A 回到栈顶");
}
