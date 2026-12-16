#include <algorithm>
#include <array>
#include <functional>
#include <iostream>
#include <map>
#include <queue>
#include <set>
#include <stack>
#include <string>
#include <utility>
#include <vector>

namespace {
int choose(int) { return 1; }
int choose(int*) { return 2; }
}

void day13()
{
    // 1. map 保存键值对；[] 遇到不存在的键会插入默认值。
    std::map<std::string, int> scores{{"Tom", 90}};
    std::pair<std::string, int> item{"Amy", 80};
    scores.insert(item);
    std::cout << scores["Tom"] << ' ' << scores["New"] << '\n'; // 90 0
    std::cout << scores.size() << '\n'; // 3
    auto found = scores.find("Nobody"); // 只查找，不插入。
    std::cout << (found == scores.end()) << ' ' << scores.size() << '\n'; // 1 3
    scores.erase("New");
    // TODO：用范围 for 打印 scores，观察按键排序的顺序。

    // 2. set 去重并排序；multi 版本允许重复键。
    std::set<int> unique{3, 1, 3, 2};
    for (int n : unique) std::cout << n << ' ';
    std::cout << '\n'; // 1 2 3
    std::multiset<int> repeated{1, 1, 2};
    std::multimap<std::string, int> courses{{"C++", 80}, {"C++", 90}};
    std::cout << repeated.count(1) << ' ' << courses.count("C++") << '\n'; // 2 2

    // 3. stack 后进先出；queue 先进先出。
    std::stack<int> stack;
    stack.push(1);
    stack.push(2);
    std::queue<int> queue;
    queue.push(1);
    queue.push(2);
    std::cout << stack.top() << ' ' << queue.front() << '\n'; // 2 1
    stack.pop(); // pop 只删除，不返回被删除的值。
    queue.pop();
    std::cout << stack.top() << ' ' << queue.front() << '\n'; // 1 2

    // 4. priority_queue 默认最大值优先，greater 改成最小值优先。
    std::priority_queue<int> high;
    std::priority_queue<int, std::vector<int>, std::greater<int>> low;
    for (int n : {2, 7, 4}) { high.push(n); low.push(n); }
    std::cout << high.top() << ' ' << low.top() << '\n'; // 7 2
    // TODO：依次输出并弹出 high 中的所有元素，预测顺序。

    // 5. 算法用 [begin, end) 区间；反向迭代器从末元素往前走。
    std::vector<int> values{3, 1, 2};
    std::sort(values.begin(), values.end());
    auto it = std::find(values.begin(), values.end(), 2);
    if (it != values.end()) std::cout << *it << '\n'; // 2
    for (auto r = values.rbegin(); r != values.rend(); ++r)
        std::cout << *r << ' ';
    std::cout << '\n'; // 3 2 1

    int sum = 0;
    std::for_each(values.begin(), values.end(), [&sum](int n) { sum += n; });
    std::cout << sum << '\n'; // 6；lambda 的 &sum 引用捕获可改外部 sum。
    // TODO：用普通范围 for 重写这个求和。

    // 6. array 固定长度；auto 推导类型，decltype 查询表达式的类型。
    std::array<int, 3> fixed{4, 5, 6};
    auto total = 0;
    for (int n : fixed) total += n;
    decltype(total) copy = total; // copy 也是 int。
    std::cout << copy << '\n'; // 15
    std::cout << choose(0) << ' ' << choose(nullptr) << '\n'; // 1 2
    // nullptr 是空指针值，能明确选择指针重载。
}

#ifndef CPP_NOTES_COMBINED
int main() { day13(); }
#endif
