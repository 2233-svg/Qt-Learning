#include "demo_support.hpp"
#include "lesson_demos.hpp"

#include <string>
#include <utility>

namespace note_demos {

namespace lesson03 {

inline int clamp_score(int score)
{
    return score < 0 ? 0 : (score > 100 ? 100 : score);
}

class Account {
public:
    explicit Account(std::string owner) : owner_(std::move(owner)) {}

    bool deposit(int cents)
    {
        if (cents <= 0)
            return false;
        balance_ += cents;
        return true;
    }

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

    lesson03::Account account("小周");
    require(account.deposit(2500), "合法存款被拒绝");
    require(!account.deposit(-1), "非法金额不应进入对象状态");
    require(account.balance() == 2500, "账户余额错误");
    require(lesson03::clamp_score(130) == 100, "inline 函数结果错误");

    out << account.owner() << " 的余额（分）=" << account.balance()
        << "；越界分数归一化=" << lesson03::clamp_score(130) << '\n';
    out << "balance_ 和 owner_ 是私有状态，调用者只能经过成员函数访问。\n";
}

} // namespace note_demos
