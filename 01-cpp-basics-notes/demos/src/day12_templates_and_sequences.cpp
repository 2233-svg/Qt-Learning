#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <algorithm>
#include <cstddef>
#include <deque>
#include <list>
#include <utility>
#include <vector>

// 本节路线：模板类型推导 -> 顺序容器选择 -> 迭代器遍历和安全删除。
namespace note_demos {

namespace lesson12 {

template<class T>
T larger(T left, T right)
{
    // T 是类型参数，编译器从实参推导它并生成具体版本。
    // 按值传参适合小型值类型；大型对象可用 const T& 避免复制。
    return left < right ? right : left;
}

template<class T>
class Box {
public:
    // 类模板用 T 决定成员类型；Box<string> 和 Box<int> 是不同的具体类型。
    // move 把按值接收的参数转交给成员，避免复制可移动的 string。
    explicit Box(T value) : value_(std::move(value)) {}
    const T& value() const { return value_; }
private:
    T value_;
};

} // namespace lesson12

void day12(std::ostream& out)
{
    heading(out, "函数/类模板、vector/list 和迭代器");

    // 同一函数模板分别推导 int 和 double；Box<string> 显式指定类模板参数。
    require(lesson12::larger(3, 9) == 9, "整数模板推导失败");
    require(lesson12::larger(1.5, 2.5) == 2.5, "浮点模板推导失败");
    const lesson12::Box<std::string> box("模板类");
    require(box.value() == "模板类", "类模板存储错误");

    // vector 连续存放元素，适合按下标访问和尾部追加。
    // erase 删除后会让删除位置及其后续迭代器失效，并返回下一个有效位置。
    // 删除时接住返回值；没有删除时才 ++it，避免继续使用失效迭代器。
    std::vector<int> values{1, 2, 3, 4, 5};
    for (auto it = values.begin(); it != values.end();) {
        if (*it % 2 == 0)
            it = values.erase(it); // erase 返回下一个有效迭代器
        else
            ++it;
    }
    require(values == std::vector<int>({1, 3, 5}), "vector 迭代器删除错误");

    // list 是双向链表，适合已定位位置的插入/删除，但不支持随机下标访问。
    // deque 支持两端插入，也支持下标访问；容器应按实际访问方式选择。
    std::list<int> linked{7, 8, 9};
    linked.push_front(6);
    require(linked.front() == 6 && linked.back() == 9, "list 首尾操作错误");
    std::deque<int> double_ended{2, 3};
    double_ended.push_front(1);
    double_ended.push_back(4);
    require(double_ended.front() == 1 && double_ended.back() == 4,
            "deque 两端插入失败");
    out << "larger(3,9)=" << lesson12::larger(3, 9) << "；Box=" << box.value() << '\n';
    out << "vector 删除偶数后={";
    // size() 返回 std::size_t（无符号大小类型），索引也用它避免有符号/无符号比较警告。
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i != 0) out << ',';
        out << values[i];
    }
    out << "}；list 支持两端插入但不支持随机下标访问；deque 支持两端操作。\n";

    // TODO：用模板写 smallest(a, b)，分别用 int 和 string 测试。
    // TODO：把 vector 删除偶数改成 erase-remove 惯用法，并解释它适用的情形。
    // TODO：尝试对 list 使用 linked[1]，理解为什么它不支持随机下标访问。
}

} // namespace note_demos
