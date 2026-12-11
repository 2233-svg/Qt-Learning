#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>
#include <utility>

// 本节主线是封装：对象自己维护状态规则，调用者只通过公开接口请求操作。
namespace note_demos {

namespace lesson03 {

// inline 允许多个翻译单元包含相同的函数定义，常用于头文件里的短函数。
// 它不保证生成机器码内联；这里主要演示可复用的边界值处理逻辑。
inline int clamp_score(int score)
{
    return score < 0 ? 0 : (score > 100 ? 100 : score);
}

class Account {
public:
    // std::move 本身不搬数据，只把 owner 标记为可移动；string 的移动构造可转交内部缓冲区，减少复制。
    // 按值接收方便同时支持左值复制和右值移动；此处 move 将参数转交给成员。
    // explicit 禁止 string 被隐式转换成 Account，要求调用处写清构造意图。
    explicit Account(std::string owner) : owner_(std::move(owner)) {}

    // 先验证再更新状态，保证余额不会因非法金额改变；bool 把操作成败告知调用者。
    bool deposit(int cents)
    {
        if (cents <= 0)
            return false;
        balance_ += cents;
        return true;
    }

    // const 成员函数承诺不修改对象。const string& 返回只读别名，避免复制名字且禁止调用者修改它。
    int balance() const { return balance_; }
    const std::string& owner() const { return owner_; }

private:
    std::string owner_;
    int balance_ = 0;
};

} // namespace lesson03

void day03(std::ostream& out)
{
    heading(out, "inline 函数、类、封装和公开接口");

    // 所有操作都走公开接口；非法金额被拒绝且余额不变，这就是封装带来的状态保护。
    lesson03::Account account("小周");
    require(account.deposit(2500), "合法存款被拒绝");
    require(!account.deposit(-1), "非法金额不应进入对象状态");
    require(account.balance() == 2500, "账户余额错误");
    require(lesson03::clamp_score(130) == 100, "inline 函数结果错误");

    out << account.owner() << " 的余额（分）=" << account.balance()
        << "；越界分数归一化=" << lesson03::clamp_score(130) << '\n';
    // 封装让类自己维护状态规则，调用者不直接写入私有成员。
    out << "balance_ 和 owner_ 是私有状态，调用者只能经过成员函数访问。\n";

    // TODO：增加 withdraw(cents)：金额必须为正且不能超过余额，成功才扣款。
    // TODO：增加 const 成员函数 is_empty()，再从 const Account 对象调用它。
    // TODO：用 -5、50、130 调用 clamp_score，说明函数处理了哪两个边界。
}

} // namespace note_demos
