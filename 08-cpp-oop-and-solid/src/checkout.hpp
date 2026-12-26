#pragma once

#include <memory>
#include <string>
#include <stdexcept>
#include <vector>

namespace checkout {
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
inline std::unique_ptr<PaymentGateway> make_gateway(const std::string& name,std::vector<std::string>& events){
    class RecordingGateway final:public PaymentGateway{public:explicit RecordingGateway(std::vector<std::string>& e):events(e){}bool charge(int cents)override{events.push_back("charge:"+std::to_string(cents));return true;}std::vector<std::string>& events;};
    if(name=="recording")return std::make_unique<RecordingGateway>(events);
    throw std::invalid_argument("unknown payment provider");
}

class RecordingReceipt final:public ReceiptSender{public:explicit RecordingReceipt(std::vector<std::string>&e):events(e){}void send(const std::string&id)override{events.push_back("receipt:"+id);}std::vector<std::string>&events;};
} // namespace checkout
