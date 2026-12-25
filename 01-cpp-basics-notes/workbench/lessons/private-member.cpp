#include "lesson_trace.hpp"  // 把观察值送到右侧。

class Account {
public:
    void deposit(int amount)
    {
        if (amount > 0)
            balance_ += amount;
    }
    int balance() const { return balance_; }

private:
    int balance_ = 0;
};

int main()
{
    Account account;
    const int amount = -5;
    account.deposit(amount);
    lesson::step("通过接口修改余额", {{"传入金额", lesson::number(amount)},
        {"余额", lesson::number(account.balance())}});
}
