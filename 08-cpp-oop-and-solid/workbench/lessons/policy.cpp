// 学习目标：用相同抽象接口替换策略，返回金额始终由策略决定。
// 动手实验：将 useDiscount 改成 false，再增加一个半价策略。
// 运行前预测：增加策略后必须给结账函数再加 if 吗？
// 验收：默认金额 900；无折扣时 1000。

#include "lesson_trace.hpp"

struct Policy {virtual ~Policy()=default;virtual int price(int cents)const=0;};
struct Full:Policy{int price(int cents)const override{return cents;}};
struct Discount:Policy{int price(int cents)const override{return cents*9/10;}};
int checkout(const Policy& policy,int cents){return policy.price(cents);}
int main(){
    Full full;Discount discount;const bool useDiscount=true;
    const Policy& chosen=useDiscount?static_cast<const Policy&>(discount):full;
    lesson::step("同一个结账入口", {{"调用方", "checkout"}, {"接口", "Policy::price"},
        {"实际对象", useDiscount ? "Discount" : "Full"}, {"原金额", "1000"},
        {"金额", lesson::number(checkout(chosen,1000))}});
}
