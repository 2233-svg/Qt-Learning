// 学习目标：将字符串选择集中在创建边界，业务使用抽象对象。
// 动手实验：把 provider 改成 unknown，对照失败位置。
// 运行前预测：创建失败以后还应该继续业务调用吗？
// 验收：默认创建本地实现，未知名称抛异常。

#include "lesson_trace.hpp"

#include <memory>
#include <stdexcept>
struct Sender{virtual ~Sender()=default;virtual std::string send()=0;};
struct Local:Sender{std::string send()override{return "local receipt";}};
std::unique_ptr<Sender> makeSender(const std::string& name){
    if(name=="local")return std::make_unique<Local>();
    throw std::invalid_argument("unknown provider");
}
int main(){
    const std::string provider="local";
    try{auto sender=makeSender(provider);lesson::step("业务调用",{{"结果",sender->send()}});}
    catch(const std::invalid_argument& error){lesson::step("创建失败",{{"原因",error.what()}});}
}
