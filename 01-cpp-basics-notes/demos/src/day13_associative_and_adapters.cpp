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

// 本节路线：关联容器按键组织数据 -> stack/queue 适配器 -> 算法通过迭代器操作容器。
namespace note_demos {

namespace lesson13 {

struct SmallerFirst {
    // priority_queue 的比较器定义优先级；left > right 让数值较小的元素位于 top。
    // 比较器必须形成严格弱序，否则容器无法可靠排序。
    bool operator()(int left, int right) const { return left > right; }
};

struct StudentId {
    int value;
    // map 的 key 必须可比较；这里按 value 升序定义严格弱序关系。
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

    // map 保存 key->value，key 唯一并按比较规则排序；pair 表示一对键和值。
    std::map<std::string, int> scores{{"小林", 90}, {"小周", 82}};
    scores["小林"] = 95;
    const std::pair<std::string, int> new_score{"小吴", 88};
    const auto inserted = scores.insert(new_score);
    require(inserted.second && inserted.first->second == 88,
            "pair/map::insert 插入失败");
    // find 只查找并返回迭代器，不会插入。迭代器可理解为指向容器元素的位置。
    // operator[] 查询不存在的 key 时会插入默认值；仅查询时用 find/at 可避免意外修改容器。
    const auto existing = scores.find("小周");
    require(existing != scores.end() && existing->second == 82, "map::find 查询失败");
    const auto old_size = scores.size();
    (void)scores["新同学"]; // operator[] 会插入缺省 value。
    require(scores.size() == old_size + 1, "map::operator[] 的插入行为有变化");
    require(scores.count("小林") == 1 && scores.erase("新同学") == 1,
            "map::count/erase 行为错误");

    // set 自动去重并排序；multi 版本允许同一个 key 出现多次。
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

    // 容器适配器只暴露特定操作：stack 后进先出，queue 先进先出。
    // priority_queue 默认让最大值在 top；自定义比较器可改变优先级方向。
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

    // array 是长度固定、可按下标访问的容器。auto 从初始化表达式推导类型。
    // decltype(total) 查询变量的声明类型；static_assert 在编译期验证该类型是 int。
    std::array<int, 3> items{4, 5, 6};
    auto total = 0;
    // range-for 依次取出元素；这里按值复制 int。大对象只读遍历常写 const auto&。
    for (const auto item : items) total += item;
    using TotalType = decltype(total);
    static_assert(std::is_same<TotalType, int>::value, "decltype 类型检查");
    // 标准算法不依赖具体容器，而是通过 begin/end 迭代器工作。
    // sort 排序；find 返回匹配位置或 end；for_each 对元素调用给定操作。
    std::vector<int> sortable{5, 1, 4, 2, 3};
    std::sort(sortable.begin(), sortable.end());
    const auto found = std::find(sortable.begin(), sortable.end(), 4);
    int algorithm_sum = 0;
    // lambda 是匿名函数对象；[&algorithm_sum] 按引用捕获外部变量，让累加结果写回原变量。
    std::for_each(sortable.begin(), sortable.end(), [&algorithm_sum](int value) {
        algorithm_sum += value;
    });
    require(found != sortable.end() && *found == 4 && algorithm_sum == 15,
            "find/sort/for_each 算法错误");
    // nullptr 有专门的空指针类型，可明确选择指针重载，避免 0 同时像整数又像空指针。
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

    // TODO：用 map 统计一段文本里每个单词出现次数，并分别用 find 和 operator[] 查询。
    // TODO：写一个捕获外部变量的 lambda 计算 vector 元素总和，比较值捕获与引用捕获。
    // TODO：用 rbegin()/rend() 反向输出 sortable，并解释反向迭代器的起点/终点。
}

} // namespace note_demos
