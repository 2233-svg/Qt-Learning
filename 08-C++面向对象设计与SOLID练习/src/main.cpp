#include "../../common/console_utf8.hpp"
#include <iostream>
#include <memory>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace {
void require(bool ok,const char* message){if(!ok)throw std::runtime_error(message);}
struct Order { std::string id; int cents; };

// ISP：每个接口只表达一个角色；DIP：服务依赖抽象，不依赖具体支付 SDK。
struct PaymentGateway { virtual ~PaymentGateway()=default; virtual bool charge(int cents)=0; };
struct ReceiptSender { virtual ~ReceiptSender()=default; virtual void send(const std::string& order_id)=0; };
struct DiscountPolicy { virtual ~DiscountPolicy()=default; virtual int final_cents(const Order&)const=0; };

struct NoDiscount final:DiscountPolicy { int final_cents(const Order& o)const override{return o.cents;} };
struct TenPercentDiscount final:DiscountPolicy { int final_cents(const Order& o)const override{return o.cents*9/10;} };

class CheckoutService {
public:
    CheckoutService(PaymentGateway& gateway,ReceiptSender& receipt,const DiscountPolicy& discount)
      :gateway_(gateway),receipt_(receipt),discount_(discount){}
    bool checkout(const Order& order){
        if(order.id.empty()||order.cents<=0)throw std::invalid_argument("order must have id and positive amount");
        const int amount=discount_.final_cents(order);
        if(amount<=0||amount>order.cents)throw std::logic_error("discount violated amount invariant");
        if(!gateway_.charge(amount))return false;
        receipt_.send(order.id);return true;
    }
private: PaymentGateway& gateway_;ReceiptSender& receipt_;const DiscountPolicy& discount_;
};

// Factory centralizes selection; add a new provider without changing CheckoutService.
std::unique_ptr<PaymentGateway> make_gateway(const std::string& name,std::vector<std::string>& events){
    class RecordingGateway final:public PaymentGateway{public:explicit RecordingGateway(std::vector<std::string>& e):events(e){}bool charge(int cents)override{events.push_back("charge:"+std::to_string(cents));return true;}std::vector<std::string>& events;};
    if(name=="recording")return std::make_unique<RecordingGateway>(events);
    throw std::invalid_argument("unknown payment provider");
}

class RecordingReceipt final:public ReceiptSender{public:explicit RecordingReceipt(std::vector<std::string>&e):events(e){}void send(const std::string&id)override{events.push_back("receipt:"+id);}std::vector<std::string>&events;};
void run_tests(){
    std::vector<std::string> events;auto gateway=make_gateway("recording",events);RecordingReceipt receipt(events);TenPercentDiscount discount;
    CheckoutService service(*gateway,receipt,discount);require(service.checkout({"A-1",1000}),"checkout should succeed");
    require(events==std::vector<std::string>{"charge:900","receipt:A-1"},"discount or notification order incorrect");
    events.clear();class Declining final:public PaymentGateway{public:bool charge(int)override{return false;}} declining;
    NoDiscount no_discount;CheckoutService failed(declining,receipt,no_discount);require(!failed.checkout({"A-2",500}),"declined payment should fail");require(events.empty(),"receipt must not be sent after decline");
    bool invalid=false;try{(void)service.checkout({"",0});}catch(const std::invalid_argument&){invalid=true;}require(invalid,"invalid order must be rejected");
}
}
int main(){console_utf8::configure();try{run_tests();std::cout<<"SOLID 演示通过：策略、依赖注入、接口隔离、工厂、失败路径。\n";return 0;}catch(const std::exception&e){std::cerr<<e.what()<<'\n';return 1;}}
