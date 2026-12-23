#include "trace_api.hpp"
// trace_api.hpp 提供工作台的可视化辅助接口，trace:: 函数会把算法状态快照发送到右侧画布。

#include <string>
#include <vector>

int main()
{
    const std::string expression = "([]{})";
    std::vector<int> stack;
    trace::stack(stack, "从左到右扫描括号表达式");

    for (const char character : expression) {
        if (character == '(' || character == '[' || character == '{') {
            stack.push_back(static_cast<unsigned char>(character));
            trace::stack(stack, std::string("左括号入栈：") + character);
            continue;
        }

        const bool matches = !stack.empty()
            && ((stack.back() == '(' && character == ')')
                || (stack.back() == '[' && character == ']')
                || (stack.back() == '{' && character == '}'));
        if (!matches) {
            trace::stack(stack, std::string("右括号不匹配：") + character);
            return 0;
        }
        stack.pop_back();
        trace::stack(stack, std::string("配对成功，弹出：") + character);
    }

    trace::stack(stack, stack.empty() ? "所有括号都匹配" : "仍有左括号没有配对");
}
