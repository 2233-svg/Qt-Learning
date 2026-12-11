#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>
#include <utility>

namespace note_demos {

namespace lesson03 {

// inline 允许函数定义放在头文件中被多个翻译单元包含；这里也演示边界值处理。
inline int clamp_score(int score)
{
    return score < 0 ? 0 : (score > 100 ? 100 : score);
}

class Account {
public:
    // explicit 避免 string 被意外隐式转换成 Account。
    explicit Account(std::string owner) : owner_(std::move(owner)) {}

    // 只接受正数，验证输入后再更新对象状态。
    bool deposit(int cents)
    {
        if (cents <= 0)
            return false;
        balance_ += cents;
        return true;
    }

    // const 成员函数承诺不修改对象；balance_ 与 owner_ 对外隐藏在 private 中。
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

    // 通过公开接口修改和读取账户；非法金额被拒绝且余额保持不变。
    lesson03::Account account("小周");
    require(account.deposit(2500), "合法存款被拒绝");
    require(!account.deposit(-1), "非法金额不应进入对象状态");
    require(account.balance() == 2500, "账户余额错误");
    require(lesson03::clamp_score(130) == 100, "inline 函数结果错误");

    out << account.owner() << " 的余额（分）=" << account.balance()
        << "；越界分数归一化=" << lesson03::clamp_score(130) << '\n';
    // 封装让类自己维护状态规则，调用者不直接写入私有成员。
    out << "balance_ 和 owner_ 是私有状态，调用者只能经过成员函数访问。\n";
}

} // namespace note_demos
