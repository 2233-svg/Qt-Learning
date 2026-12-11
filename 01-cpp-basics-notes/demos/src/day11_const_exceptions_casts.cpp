#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <stdexcept>
#include <string>
#include <type_traits>

namespace note_demos {

namespace lesson11 {

class ExplicitScore {
public:
    // explicit 阻止 int 自动隐式构造成 ExplicitScore。
    explicit ExplicitScore(int value) : value_(value) {}
    int value() const { return value_; }
private:
    int value_;
};

class ViewCounter {
public:
    explicit ViewCounter(int score) : score_(score) {}
    // const 读取函数只改变 mutable 计数，不改变逻辑上的分数值。
    int score() const { ++reads_; return score_; }
    int reads() const { return reads_; }
    void set_score(int score) { score_ = score; }
private:
    int score_;
    mutable int reads_ = 0;
};

int parse_positive(int value)
{
    // 错误输入通过异常传回调用方，而不是返回一个伪造的正常结果。
    if (value <= 0)
        throw std::invalid_argument("数值必须是正数");
    return value;
}

} // namespace lesson11

void day11(std::ostream& out)
{
    heading(out, "const、异常、类型转换和 explicit");

    // is_convertible 在编译期验证 explicit 确实禁止隐式转换。
    static_assert(!std::is_convertible<int, lesson11::ExplicitScore>::value,
                  "explicit 禁止隐式转换");
    const lesson11::ExplicitScore score(88);
    require(score.value() == 88, "显式构造结果错误");

    // const 引用可以调用 const 成员函数；mutable reads_ 仍允许更新。
    lesson11::ViewCounter counter(70);
    const lesson11::ViewCounter& read_only = counter;
    require(read_only.score() == 70 && read_only.score() == 70, "const 读取失败");
    require(counter.reads() == 2, "mutable 读计数没有更新");
    counter.set_score(71);

    // 这里原对象不是 const，所以通过 const_cast 去掉只读视图后读取是合法的。
    // 不要用 const_cast 修改真正声明为 const 的对象。
    int original = 5;
    const int& view = original;
    int& mutable_view = const_cast<int&>(view);
    require(mutable_view == original, "const_cast 只应恢复同一对象的可写视图");
    // static_cast 表达明确的数值类型转换；try/catch 演示接收并处理异常。
    const double converted = static_cast<double>(counter.score());
    require(converted == 71.0, "static_cast 转换失败");

    bool caught = false;
    try {
        (void)lesson11::parse_positive(0);
    } catch (const std::invalid_argument&) {
        caught = true;
    }
    require(caught, "异常没有被捕获");
    out << "explicit 分数=" << score.value() << "；const 读取次数=" << counter.reads()
        << "；安全数值转换=" << converted << '\n';
    out << "const_cast 只用于恢复类型视图；修改原本 const 的对象会导致未定义行为。\n";
    out << "非法输入由异常信号错误，调用方用 try/catch 决定如何处理。\n";
}

} // namespace note_demos
