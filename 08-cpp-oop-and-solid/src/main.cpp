#include "../../common/console_utf8.hpp"
#include "checkout.hpp"
#include <iostream>
#include <memory>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace {
void require(bool ok,const char* message){if(!ok)throw std::runtime_error(message);}
using namespace checkout;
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
