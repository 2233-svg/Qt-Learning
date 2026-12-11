#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <algorithm>
#include <deque>
#include <list>
#include <utility>
#include <vector>

namespace note_demos {

namespace lesson12 {

template<class T>
T larger(T left, T right)
{
    // 调用时由实参推导 T；同一次调用的两个实参类型需要一致。
    return left < right ? right : left;
}

template<class T>
class Box {
public:
    // 类模板把 T 当作成员值的类型，例如 Box<std::string>。
    explicit Box(T value) : value_(std::move(value)) {}
    const T& value() const { return value_; }
private:
    T value_;
};

} // namespace lesson12

void day12(std::ostream& out)
{
    heading(out, "函数/类模板、vector/list 和迭代器");

    // 同一函数模板分别实例化为 int 和 double；Box 使用 string 类型。
    require(lesson12::larger(3, 9) == 9, "整数模板推导失败");
    require(lesson12::larger(1.5, 2.5) == 2.5, "浮点模板推导失败");
    const lesson12::Box<std::string> box("模板类");
    require(box.value() == "模板类", "类模板存储错误");

    // erase 会使被删位置及其后续迭代器失效，并返回下一个有效位置。
    // 因此删除时接住返回值；没有删除时才手动 ++it。
    std::vector<int> values{1, 2, 3, 4, 5};
    for (auto it = values.begin(); it != values.end();) {
        if (*it % 2 == 0)
            it = values.erase(it); // erase 返回下一个有效迭代器
        else
            ++it;
    }
    require(values == std::vector<int>({1, 3, 5}), "vector 迭代器删除错误");

    // list 不支持随机下标访问；deque 支持两端插入，且可随机访问。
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
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i != 0) out << ',';
        out << values[i];
    }
    out << "}；list 支持两端插入但不支持随机下标访问；deque 支持两端操作。\n";
}

} // namespace note_demos
