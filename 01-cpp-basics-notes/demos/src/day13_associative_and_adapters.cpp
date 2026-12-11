#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <algorithm>
#include <array>
#include <functional>
#include <map>
#include <queue>
#include <set>
#include <stack>
#include <string>
#include <type_traits>
#include <utility>
#include <vector>

namespace note_demos {

namespace lesson13 {

struct SmallerFirst {
    // priority_queue 默认最大值优先；这个比较器让较小值优先出队。
    bool operator()(int left, int right) const { return left > right; }
};

struct StudentId {
    int value;
    // map 需要 key 可比较；这里定义按 value 升序的严格弱序关系。
    friend bool operator<(StudentId left, StudentId right)
    {
        return left.value < right.value;
    }
};

int select_overload(int*) { return 1; }
int select_overload(int) { return 2; }

} // namespace lesson13

void day13(std::ostream& out)
{
    heading(out, "map/set、适配器、array、auto/decltype 与 range-for");

    // map 的 key 唯一且按序保存；pair 提供一个待插入的键值对。
    std::map<std::string, int> scores{{"小林", 90}, {"小周", 82}};
    scores["小林"] = 95;
    const std::pair<std::string, int> new_score{"小吴", 88};
    const auto inserted = scores.insert(new_score);
    require(inserted.second && inserted.first->second == 88,
            "pair/map::insert 插入失败");
    // find 不会插入元素；operator[] 查不到 key 时会创建默认值，这里特意验证该行为。
    const auto existing = scores.find("小周");
    require(existing != scores.end() && existing->second == 82, "map::find 查询失败");
    const auto old_size = scores.size();
    (void)scores["新同学"]; // operator[] 会插入缺省 value。
    require(scores.size() == old_size + 1, "map::operator[] 的插入行为有变化");
    require(scores.count("小林") == 1 && scores.erase("新同学") == 1,
            "map::count/erase 行为错误");

    // set 去重并排序；multiset/multimap 允许重复键。
    std::set<int> unique_values{3, 1, 3, 2};
    require(unique_values.size() == 3 && *unique_values.begin() == 1,
            "set 去重/有序行为错误");
    std::multiset<int> repeated_values{1, 1, 2};
    std::multimap<std::string, int> course_scores;
    course_scores.emplace("C++", 90);
    course_scores.emplace("C++", 95);
    require(repeated_values.count(1) == 2 && course_scores.count("C++") == 2,
            "multiset/multimap 应允许重复 key/value");
    std::map<lesson13::StudentId, std::string> students;
    students.emplace(lesson13::StudentId{7}, "小陈");
    require(students.at(lesson13::StudentId{7}) == "小陈",
            "自定义 key 的严格弱序比较失败");

    // stack 是后进先出，queue 是先进先出；priority_queue 默认取最大值。
    std::stack<int> lifo;
    lifo.push(1);
    lifo.push(2);
    const int last_in = lifo.top();
    lifo.pop();
    std::queue<int> fifo;
    fifo.push(1);
    fifo.push(2);
    const int first_out = fifo.front();
    fifo.pop();
    std::priority_queue<int> priority;
    priority.push(2);
    priority.push(7);
    priority.push(4);
    const int highest = priority.top();
    std::priority_queue<int, std::vector<int>, lesson13::SmallerFirst> smallest_first;
    smallest_first.push(2);
    smallest_first.push(7);
    smallest_first.push(4);
    const int lowest = smallest_first.top();

    // array 是固定长度容器；auto 推导变量类型，decltype 可查询表达式类型。
    std::array<int, 3> items{4, 5, 6};
    auto total = 0;
    for (const auto item : items) total += item;
    using TotalType = decltype(total);
    static_assert(std::is_same<TotalType, int>::value, "decltype 类型检查");
    // sort 排序后，find 搜索值，for_each 对每个元素执行操作。
    std::vector<int> sortable{5, 1, 4, 2, 3};
    std::sort(sortable.begin(), sortable.end());
    const auto found = std::find(sortable.begin(), sortable.end(), 4);
    int algorithm_sum = 0;
    std::for_each(sortable.begin(), sortable.end(), [&algorithm_sum](int value) {
        algorithm_sum += value;
    });
    require(found != sortable.end() && *found == 4 && algorithm_sum == 15,
            "find/sort/for_each 算法错误");
    // nullptr 是专门的空指针字面量，优先匹配指针重载，而不是 int 重载。
    const int null_overload = lesson13::select_overload(nullptr);
    require(null_overload == 1, "nullptr 未按空指针类型选择重载");
    const auto reverse_first = *sortable.rbegin();
    require(last_in == 2 && first_out == 1 && highest == 7 && lowest == 2 && total == 15,
            "容器适配器或 range-for 结果错误");
    require(reverse_first == 5, "反向迭代器起点错误");

    out << "map 按 key 排序，set 去重；map::operator[] 查不到时会插入。\n";
    out << "stack top=" << last_in << "；queue front=" << first_out
        << "；默认 priority_queue top=" << highest << "；自定义比较器 top=" << lowest
        << "；array range-for sum=" << total << '\n';
    out << "std::map 的具体树结构由标准库实现决定，标准不保证必须使用红黑树。\n";
    out << "pair/map::insert、multimap/multiset、自定义 key、find/sort/for_each 和反向迭代器已验证。\n";
    out << "nullptr 具有专门的空指针类型，可消除用 0/NULL 调用重载时的歧义。\n";
}

} // namespace note_demos
