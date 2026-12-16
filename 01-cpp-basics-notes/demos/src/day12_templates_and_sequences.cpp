#include <deque>
#include <iostream>
#include <list>
#include <vector>

namespace {
template<class T>
T larger(T a, T b) { return a > b ? a : b; }

template<class T>
struct Box { T value; };
}

void day12()
{
    // 1. 同一份模板，处理不同类型。
    std::cout << larger(2, 5) << ' ' << larger(1.5, 2.5) << '\n'; // 5 2.5
    Box<int> box{8};
    std::cout << box.value << '\n'; // 8
    // TODO：写 smaller<T>；再创建一个 Box<double>。

    // 2. vector 支持下标，push_back 在末尾添加。
    std::vector<int> values{1, 2, 3};
    values.push_back(4);
    std::cout << values[0] << ' ' << values.size() << '\n'; // 1 4
    // 迭代器类似位置指针：begin 是首元素，end 是末尾之后，不能解引用 end。
    for (auto it = values.begin(); it != values.end(); ++it)
        std::cout << *it << ' ';
    std::cout << '\n'; // 1 2 3 4

    // 3. 删除时接住 erase 返回的下一个有效迭代器。
    for (auto it = values.begin(); it != values.end();) {
        if (*it % 2 == 0)
            it = values.erase(it);
        else
            ++it;
    }
    for (int value : values)
        std::cout << value << ' ';
    std::cout << '\n'; // 1 3
    // TODO：改成删除奇数，预测剩余元素。
    // vector 扩容后旧迭代器可能失效；erase 后删除位置及之后的迭代器失效。

    // 4. list 是链表，不支持 []；deque 支持两端添加和 []。
    std::list<int> linked{2, 3};
    linked.push_front(1);
    std::cout << linked.front() << ' ' << linked.back() << '\n'; // 1 3
    std::deque<int> queue{2};
    queue.push_front(1);
    queue.push_back(3);
    std::cout << queue[0] << ' ' << queue[2] << '\n'; // 1 3
    // TODO：给三个容器各加一个元素，用范围 for 输出所有元素。
}

#ifndef CPP_NOTES_COMBINED
int main() { day12(); }
#endif
