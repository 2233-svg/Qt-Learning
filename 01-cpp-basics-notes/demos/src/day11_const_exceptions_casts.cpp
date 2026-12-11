#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <stdexcept>
#include <string>
#include <type_traits>

// 本节路线：const/mutable -> explicit -> 异常传递 -> static_cast/const_cast 的边界。
namespace note_demos {

namespace lesson11 {

class ExplicitScore {
public:
    // explicit 禁止 int 自动隐式构造成 ExplicitScore，避免不清晰的类型转换。
    explicit ExplicitScore(int value) : value_(value) {}
    int value() const { return value_; }
private:
    int value_;
};

class ViewCounter {
public:
    explicit ViewCounter(int score) : score_(score) {}
    // const 成员函数承诺不改变逻辑状态；mutable 可更新读取次数这类辅助状态。
    int score() const { ++reads_; return score_; }
    int reads() const { return reads_; }
    void set_score(int score) { score_ = score; }
private:
    int score_;
    mutable int reads_ = 0;
};

int parse_positive(int value)
{
    // throw 中断当前函数并把错误交给调用方；异常适合无法用正常结果表达的失败。
    // 不要用异常代替普通的 if/else 分支。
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

    // const 引用只能调用 const 成员函数；mutable reads_ 仍允许更新。
    lesson11::ViewCounter counter(70);
    const lesson11::ViewCounter& read_only = counter;
    require(read_only.score() == 70 && read_only.score() == 70, "const 读取失败");
    require(counter.reads() == 2, "mutable 读计数没有更新");
    counter.set_score(71);

    // view 是只读视图，但 original 本身不是 const，所以去掉视图上的 const 后仍可合法访问。
    // 若对象本身声明为 const，再用 const_cast 修改它会导致未定义行为。
    int original = 5;
    const int& view = original;
    int& mutable_view = const_cast<int&>(view);
    require(mutable_view == original, "const_cast 只应恢复同一对象的可写视图");
    // static_cast 表达编译期已知的数值转换；try/catch 捕获指定异常并恢复正常流程。
    const double converted = static_cast<double>(counter.score());
    require(converted == 71.0, "static_cast 转换失败");

    bool caught = false;
    try {
        (void)lesson11::parse_positive(0);
    // 按 const 引用捕获具体异常类型，避免复制异常对象；捕获后恢复正常流程。
    } catch (const std::invalid_argument&) {
        caught = true;
    }
    require(caught, "异常没有被捕获");
    out << "explicit 分数=" << score.value() << "；const 读取次数=" << counter.reads()
        << "；安全数值转换=" << converted << '\n';
    out << "const_cast 只用于恢复类型视图；修改原本 const 的对象会导致未定义行为。\n";
    out << "非法输入由异常信号错误，调用方用 try/catch 决定如何处理。\n";

    // TODO：让 parse_positive 返回 double；遇到非正数仍抛 invalid_argument。
    // TODO：增加只读调用计数接口，解释为什么它可以声明为 const 成员函数。
    // TODO：对真正声明为 const 的对象用 const_cast 写入（不要运行），解释它为何不安全。
}

} // namespace note_demos
